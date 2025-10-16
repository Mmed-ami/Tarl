# 📊 Guide d'Import/Export Excel - Plateforme TARL

## ✅ Fonctionnalités Implémentées

Le système d'import/export Excel est maintenant **100% opérationnel** ! 🎉

### Formats Supportés
- ✅ **Excel** (.xlsx) - Format Microsoft Excel
- ✅ **CSV** (.csv) - Format texte séparé par virgules
- ✅ **Templates** - Modèles pré-formatés pour faciliter l'import

---

## 🚀 Comment Utiliser

### 1️⃣ **EXPORTER des Utilisateurs**

#### Via l'API REST

**Exporter TOUS les utilisateurs en Excel :**
```bash
GET http://localhost:8081/api/users/public/export?format=excel
```

**Exporter uniquement les étudiants en CSV :**
```bash
GET http://localhost:8081/api/users/public/export?format=csv&role=STUDENT
```

**Exporter uniquement les enseignants en Excel :**
```bash
GET http://localhost:8081/api/users/public/export?format=excel&role=TEACHER
```

#### Paramètres
- `format` : `excel` ou `csv` (par défaut : `excel`)
- `role` : `STUDENT`, `TEACHER`, `ADMIN` (optionnel, si absent = tous les rôles)

---

### 2️⃣ **TÉLÉCHARGER un Template**

Avant d'importer, téléchargez un template pré-formaté :

**Template pour les étudiants :**
```bash
GET http://localhost:8081/api/users/public/template?role=STUDENT
```

**Template pour les enseignants :**
```bash
GET http://localhost:8081/api/users/public/template?role=TEACHER
```

**Template pour les administrateurs :**
```bash
GET http://localhost:8081/api/users/public/template?role=ADMIN
```

---

### 3️⃣ **IMPORTER des Utilisateurs**

#### Via l'API REST

**Importer depuis Excel :**
```bash
POST http://localhost:8081/api/users/public/import
Content-Type: multipart/form-data

file: [votre_fichier.xlsx]
format: excel
```

**Importer depuis CSV :**
```bash
POST http://localhost:8081/api/users/public/import
Content-Type: multipart/form-data

file: [votre_fichier.csv]
format: csv
```

---

## 📝 Format des Fichiers

### Pour les ÉTUDIANTS

| Email | Mot de passe | Prénom | Nom | Classe (CE1-CE6) | École | Date de naissance | Téléphone parent | Email parent |
|-------|--------------|--------|-----|------------------|-------|-------------------|------------------|--------------|
| alami@tarl.ma | alami2025! | Ahmed | Alami | CE3 | École Primaire Atlas | 2015-03-15 | +212600000000 | parent.alami@email.com |
| bennani@tarl.ma | bennani2025! | Fatima | Bennani | CE4 | École Ibn Sina | 2014-07-22 | +212611111111 | parent.bennani@email.com |

**Classes valides :** CE1, CE2, CE3, CE4, CE5, CE6

### Pour les ENSEIGNANTS

| Email | Mot de passe | Prénom | Nom | Matière | École | Téléphone | Années d'expérience |
|-------|--------------|--------|-----|---------|-------|-----------|---------------------|
| prof.karimi@tarl.ma | prof2025! | Samira | Karimi | Mathématiques | École Primaire Atlas | +212622222222 | 8 |
| prof.alaoui@tarl.ma | prof2025! | Rachid | Alaoui | Français | École Ibn Sina | +212633333333 | 12 |

### Pour les ADMINISTRATEURS

| Email | Mot de passe | Prénom | Nom | Département | Niveau d'accès |
|-------|--------------|--------|-----|-------------|----------------|
| admin.tazi@tarl.ma | admin2025! | Nadia | Tazi | Direction | SUPER_ADMIN |
| admin.idrissi@tarl.ma | admin2025! | Karim | Idrissi | IT | STANDARD |

**Niveaux d'accès valides :** SUPER_ADMIN, ADMIN, STANDARD

---

## 🔧 Utilisation depuis PowerShell

### Script PowerShell pour Télécharger un Template

```powershell
# Télécharger le template pour étudiants
$output = "template_students.xlsx"
Invoke-WebRequest -Uri "http://localhost:8081/api/users/public/template?role=STUDENT" -OutFile $output
Write-Host "Template téléchargé: $output" -ForegroundColor Green
```

### Script PowerShell pour Exporter les Utilisateurs

```powershell
# Exporter tous les étudiants en Excel
$output = "export_students_$(Get-Date -Format 'yyyyMMdd_HHmmss').xlsx"
Invoke-WebRequest -Uri "http://localhost:8081/api/users/public/export?format=excel&role=STUDENT" -OutFile $output
Write-Host "Export réussi: $output" -ForegroundColor Green
```

### Script PowerShell pour Importer des Utilisateurs

```powershell
# Importer des utilisateurs depuis Excel
$filePath = "C:\chemin\vers\votre\fichier.xlsx"

$form = @{
    file = Get-Item -Path $filePath
    format = "excel"
}

$response = Invoke-WebRequest -Uri "http://localhost:8081/api/users/public/import" `
    -Method Post `
    -Form $form

$result = $response.Content | ConvertFrom-Json
Write-Host "Import réussi: $($result.count) utilisateurs importés" -ForegroundColor Green
```

---

## 🎯 Exemples d'Utilisation Concrets

### Scénario 1 : Importer 100 Nouveaux Étudiants

1. **Télécharger le template :**
   ```bash
   curl -o template.xlsx "http://localhost:8081/api/users/public/template?role=STUDENT"
   ```

2. **Remplir le template** avec vos 100 étudiants dans Excel

3. **Importer le fichier :**
   ```bash
   curl -X POST "http://localhost:8081/api/users/public/import" \
     -F "file=@template.xlsx" \
     -F "format=excel"
   ```

### Scénario 2 : Exporter tous les Enseignants pour Analyse

```bash
curl -o enseignants.xlsx "http://localhost:8081/api/users/public/export?format=excel&role=TEACHER"
```

Vous obtiendrez un fichier Excel avec tous les enseignants que vous pouvez analyser dans Excel.

### Scénario 3 : Migration de Données depuis un autre Système

1. Exportez vos données existantes en CSV
2. Formatez-les selon le template TARL
3. Importez-les via l'API

---

## ⚠️ Points Importants

### Format des Mots de Passe
- **Étudiants** : Utilisent le format `nom2025!` (exemple: `alami2025!`)
- Les mots de passe sont stockés en **texte clair** (PlainText) selon la configuration actuelle

### Validation des Données
- **Email** : Doit être unique dans le système
- **Classe** : Uniquement CE1 à CE6 (pas de CP ou CM)
- **Date de naissance** : Format `YYYY-MM-DD` (exemple: `2015-03-15`)
- **Rôle** : STUDENT, TEACHER, ou ADMIN (en majuscules)

### Gestion des Erreurs
- Si une ligne contient des erreurs, elle est **ignorée** et l'import continue
- Les erreurs sont **loguées** dans la console du service
- Un rapport d'import indique le nombre d'utilisateurs importés avec succès

---

## 🛠️ Configuration Technique

### Dépendances Maven Ajoutées

```xml
<!-- Apache POI for Excel -->
<dependency>
    <groupId>org.apache.poi</groupId>
    <artifactId>poi</artifactId>
    <version>5.2.3</version>
</dependency>
<dependency>
    <groupId>org.apache.poi</groupId>
    <artifactId>poi-ooxml</artifactId>
    <version>5.2.3</version>
</dependency>

<!-- Apache Commons CSV -->
<dependency>
    <groupId>org.apache.commons</groupId>
    <artifactId>commons-csv</artifactId>
    <version>1.10.0</version>
</dependency>
```

### Fichiers Créés/Modifiés

1. ✅ `backend/auth-service/pom.xml` - Dépendances ajoutées
2. ✅ `backend/auth-service/src/main/java/com/tarl/authservice/service/ExcelImportExportService.java` - Service créé
3. ✅ `backend/auth-service/src/main/java/com/tarl/authservice/controller/UserController.java` - Endpoints ajoutés

---

## 📡 Endpoints API Disponibles

| Méthode | Endpoint | Description |
|---------|----------|-------------|
| GET | `/api/users/public/export` | Exporter des utilisateurs (Excel ou CSV) |
| POST | `/api/users/public/import` | Importer des utilisateurs depuis Excel/CSV |
| GET | `/api/users/public/template` | Télécharger un template Excel pré-formaté |

---

## 🧪 Test Rapide

### 1. Démarrer le Backend
```powershell
cd backend
mvn clean install
cd auth-service
mvn spring-boot:run
```

### 2. Télécharger un Template
```powershell
Invoke-WebRequest -Uri "http://localhost:8081/api/users/public/template?role=STUDENT" -OutFile "template_test.xlsx"
```

### 3. Ouvrir le Template
Ouvrez `template_test.xlsx` dans Excel et ajoutez quelques étudiants de test.

### 4. Importer le Template
```powershell
$form = @{
    file = Get-Item -Path "template_test.xlsx"
    format = "excel"
}

Invoke-WebRequest -Uri "http://localhost:8081/api/users/public/import" -Method Post -Form $form
```

### 5. Vérifier l'Import
```powershell
Invoke-RestMethod -Uri "http://localhost:8081/api/users/public/all" -Method Get
```

---

## 💡 Conseils et Bonnes Pratiques

### 1. Préparation des Données
- Utilisez **toujours** les templates fournis
- Vérifiez les données avant l'import
- Faites un **backup** de la base de données avant un import massif

### 2. Performance
- Pour importer plus de 1000 utilisateurs, divisez en plusieurs fichiers
- L'import se fait ligne par ligne, les erreurs n'arrêtent pas le processus

### 3. Sécurité
- Les endpoints sont publics (pour le développement)
- En production, ajoutez une authentification
- Limitez la taille des fichiers uploadés

### 4. Formats de Date
- Utilisez toujours le format ISO : `YYYY-MM-DD`
- Exemple : `2015-03-15` pour le 15 mars 2015

---

## 🎓 Cas d'Usage Réels

### École avec 500 Élèves
1. Le directeur télécharge le template étudiant
2. Il le remplit avec les 500 élèves (ou demande à chaque enseignant de remplir sa classe)
3. Il importe le fichier complet
4. Tous les élèves sont créés en quelques secondes

### Nouvelle Rentrée Scolaire
1. Exporter les élèves de l'année précédente
2. Mettre à jour les classes (CE2 → CE3, etc.)
3. Réimporter ou mettre à jour en masse

### Rapports et Statistiques
1. Exporter tous les utilisateurs en Excel
2. Utiliser les fonctions Excel pour analyser
3. Créer des graphiques et tableaux de bord

---

## 🐛 Dépannage

### Problème : "Erreur lors de l'import"
- Vérifiez que le fichier n'est pas corrompu
- Assurez-vous que toutes les colonnes requises sont présentes
- Vérifiez les formats de date

### Problème : "Email déjà existant"
- Les emails doivent être uniques
- Vérifiez qu'il n'y a pas de doublons dans votre fichier
- Vérifiez que l'utilisateur n'existe pas déjà en base

### Problème : "Classe invalide"
- Utilisez uniquement : CE1, CE2, CE3, CE4, CE5, CE6
- Pas de CP ou CM (selon la configuration du projet)

---

## 🎉 Félicitations !

Vous disposez maintenant d'un système complet d'import/export pour gérer efficacement vos utilisateurs !

**Prochaines étapes possibles :**
- Ajouter une interface graphique dans le frontend
- Implémenter la validation avancée des données
- Ajouter des rapports d'erreurs détaillés
- Créer des imports planifiés automatiques

---

**Besoin d'aide ?** Consultez les logs du service auth-service pour plus de détails sur les erreurs.

