# 🧪 Tests d'Import/Export Excel - Guide Pratique

## 🎯 Objectif
Tester rapidement toutes les fonctionnalités d'import/export Excel.

---

## ✅ Prérequis

1. **Backend démarré** sur le port 8081
2. **Base de données PostgreSQL** accessible
3. **PowerShell** ou **curl** installé

---

## 🚀 Tests Rapides

### Test 1 : Télécharger un Template Excel

**Windows PowerShell :**
```powershell
.\telecharger-template-excel.ps1 -Role STUDENT
```

**Linux/Mac (curl) :**
```bash
curl -o template_student.xlsx "http://localhost:8081/api/users/public/template?role=STUDENT"
```

**Résultat attendu :**
- ✅ Fichier `template_import_student_[date].xlsx` créé
- ✅ Le fichier s'ouvre dans Excel
- ✅ En-têtes présents : Email, Mot de passe, Prénom, Nom, Classe, École, etc.

---

### Test 2 : Importer des Utilisateurs

**Étape 1 : Préparer le fichier**

Ouvrez le template téléchargé et ajoutez ces 3 étudiants de test :

| Email | Mot de passe | Prénom | Nom | Classe | École | Date de naissance | Téléphone parent | Email parent |
|-------|--------------|--------|-----|--------|-------|-------------------|------------------|--------------|
| test.alami@tarl.ma | alami2025! | Ahmed | Alami | CE3 | École Test | 2015-03-15 | +212600000000 | parent.alami@test.ma |
| test.bennani@tarl.ma | bennani2025! | Fatima | Bennani | CE4 | École Test | 2014-07-22 | +212611111111 | parent.bennani@test.ma |
| test.idrissi@tarl.ma | idrissi2025! | Youssef | Idrissi | CE5 | École Test | 2013-11-05 | +212622222222 | parent.idrissi@test.ma |

**Étape 2 : Sauvegarder le fichier**

Sauvegardez sous le nom `test_import_students.xlsx`

**Étape 3 : Importer**

**Windows PowerShell :**
```powershell
.\importer-utilisateurs-excel.ps1 -FilePath "test_import_students.xlsx"
```

**Linux/Mac (curl) :**
```bash
curl -X POST "http://localhost:8081/api/users/public/import" \
  -F "file=@test_import_students.xlsx" \
  -F "format=excel"
```

**Résultat attendu :**
```json
{
  "message": "Import réussi",
  "count": 3,
  "users": [
    {"id": 123, "email": "test.alami@tarl.ma", "role": "STUDENT"},
    {"id": 124, "email": "test.bennani@tarl.ma", "role": "STUDENT"},
    {"id": 125, "email": "test.idrissi@tarl.ma", "role": "STUDENT"}
  ]
}
```

---

### Test 3 : Vérifier l'Import

**Windows PowerShell :**
```powershell
.\afficher-users.ps1
```

**Linux/Mac (curl) :**
```bash
curl "http://localhost:8081/api/users/public/all" | jq
```

**Résultat attendu :**
- ✅ Les 3 nouveaux utilisateurs apparaissent dans la liste
- ✅ Leurs profils étudiants sont correctement créés
- ✅ Toutes les informations sont présentes

---

### Test 4 : Exporter les Utilisateurs

**Windows PowerShell :**
```powershell
.\exporter-utilisateurs-excel.ps1 -Role STUDENT -Format excel
```

**Linux/Mac (curl) :**
```bash
curl -o export_students.xlsx "http://localhost:8081/api/users/public/export?format=excel&role=STUDENT"
```

**Résultat attendu :**
- ✅ Fichier `export_students_[date].xlsx` créé
- ✅ Le fichier contient tous les étudiants (y compris les 3 de test)
- ✅ Toutes les colonnes sont remplies correctement

---

### Test 5 : Export CSV

**Windows PowerShell :**
```powershell
.\exporter-utilisateurs-excel.ps1 -Role STUDENT -Format csv
```

**Linux/Mac (curl) :**
```bash
curl -o export_students.csv "http://localhost:8081/api/users/public/export?format=csv&role=STUDENT"
```

**Résultat attendu :**
- ✅ Fichier CSV créé
- ✅ Format correct (virgules, guillemets si nécessaire)
- ✅ Peut être ouvert dans Excel ou un éditeur de texte

---

### Test 6 : Import CSV

**Étape 1 : Préparer un fichier CSV**

Créez un fichier `test_import.csv` avec ce contenu :

```csv
Email,Mot de passe,Rôle,Prénom,Nom,Classe,École,Date de naissance,Téléphone parent,Email parent
test.karimi@tarl.ma,karimi2025!,STUDENT,Sara,Karimi,CE2,École CSV,2016-05-20,+212633333333,parent.karimi@test.ma
test.tazi@tarl.ma,tazi2025!,STUDENT,Omar,Tazi,CE3,École CSV,2015-09-10,+212644444444,parent.tazi@test.ma
```

**Étape 2 : Importer**

**Windows PowerShell :**
```powershell
.\importer-utilisateurs-excel.ps1 -FilePath "test_import.csv" -Format csv
```

**Linux/Mac (curl) :**
```bash
curl -X POST "http://localhost:8081/api/users/public/import" \
  -F "file=@test_import.csv" \
  -F "format=csv"
```

**Résultat attendu :**
- ✅ 2 nouveaux utilisateurs créés
- ✅ Aucune erreur

---

### Test 7 : Templates pour Enseignants et Admins

**Template Enseignant :**
```powershell
.\telecharger-template-excel.ps1 -Role TEACHER
```

**Template Admin :**
```powershell
.\telecharger-template-excel.ps1 -Role ADMIN
```

**Résultat attendu :**
- ✅ Chaque template a des colonnes appropriées au rôle
- ✅ Ligne d'exemple présente dans chaque template

---

## 🐛 Tests de Gestion d'Erreurs

### Test E1 : Email Dupliqué

Essayez d'importer deux fois le même fichier.

**Résultat attendu :**
- ❌ Erreur : "Email déjà existant"
- ✅ L'erreur est claire et explicite

---

### Test E2 : Classe Invalide

Créez un fichier avec une classe invalide (ex: "CP" ou "CM1").

**Résultat attendu :**
- ⚠️ L'utilisateur est créé avec la classe par défaut (CE1)
- ✅ Ou erreur claire si la validation est stricte

---

### Test E3 : Date Invalide

Utilisez une date mal formatée (ex: "15/03/2015" au lieu de "2015-03-15").

**Résultat attendu :**
- ⚠️ La date est ignorée (null)
- ✅ L'utilisateur est quand même créé

---

### Test E4 : Fichier Vide

Importez un fichier Excel vide (juste l'en-tête, sans données).

**Résultat attendu :**
```json
{
  "message": "Import réussi",
  "count": 0,
  "users": []
}
```

---

### Test E5 : Fichier Corrompu

Essayez d'importer un fichier qui n'est pas un vrai Excel.

**Résultat attendu :**
- ❌ Erreur claire : "Format de fichier invalide" ou similaire

---

## 📊 Test de Performance

### Import Massif

Créez un fichier Excel avec **100 étudiants**.

**Script PowerShell pour générer les données :**
```powershell
# Créer un fichier avec 100 étudiants de test
$students = @()
for ($i = 1; $i -le 100; $i++) {
    $students += [PSCustomObject]@{
        Email = "etudiant$i@test.tarl.ma"
        'Mot de passe' = "etudiant${i}2025!"
        'Prénom' = "Prénom$i"
        'Nom' = "Nom$i"
        'Classe' = @("CE1","CE2","CE3","CE4","CE5","CE6") | Get-Random
        'École' = "École Test"
        'Date de naissance' = "201$((1..6) | Get-Random)-0$((1..9) | Get-Random)-$((10..28) | Get-Random)"
        'Téléphone parent' = "+2126$((1..9) | Get-Random)0000000"
        'Email parent' = "parent$i@test.ma"
    }
}

$students | Export-Csv -Path "100_students.csv" -NoTypeInformation -Encoding UTF8
Write-Host "Fichier créé: 100_students.csv" -ForegroundColor Green
```

**Importer :**
```powershell
.\importer-utilisateurs-excel.ps1 -FilePath "100_students.csv" -Format csv
```

**Résultat attendu :**
- ✅ 100 utilisateurs créés
- ✅ Temps d'import raisonnable (< 10 secondes)
- ✅ Aucune erreur mémoire

---

## ✅ Checklist Complète

Cochez au fur et à mesure :

- [ ] ✅ Téléchargement template STUDENT fonctionne
- [ ] ✅ Téléchargement template TEACHER fonctionne
- [ ] ✅ Téléchargement template ADMIN fonctionne
- [ ] ✅ Import Excel (3 étudiants) réussi
- [ ] ✅ Import CSV (2 étudiants) réussi
- [ ] ✅ Export Excel de tous les utilisateurs
- [ ] ✅ Export CSV de tous les utilisateurs
- [ ] ✅ Export filtré par rôle (STUDENT uniquement)
- [ ] ✅ Vérification des données importées
- [ ] ✅ Gestion d'erreur : email dupliqué
- [ ] ✅ Gestion d'erreur : classe invalide
- [ ] ✅ Gestion d'erreur : date invalide
- [ ] ✅ Gestion d'erreur : fichier vide
- [ ] ✅ Import massif (100+ utilisateurs)

---

## 🎯 Résumé des Endpoints Testés

| Endpoint | Méthode | Testé | Status |
|----------|---------|-------|--------|
| `/api/users/public/template?role=STUDENT` | GET | ☐ | |
| `/api/users/public/template?role=TEACHER` | GET | ☐ | |
| `/api/users/public/template?role=ADMIN` | GET | ☐ | |
| `/api/users/public/import` (Excel) | POST | ☐ | |
| `/api/users/public/import` (CSV) | POST | ☐ | |
| `/api/users/public/export?format=excel` | GET | ☐ | |
| `/api/users/public/export?format=csv` | GET | ☐ | |
| `/api/users/public/export?role=STUDENT` | GET | ☐ | |

---

## 🚨 En Cas de Problème

### Le service ne répond pas
```powershell
# Vérifier que le backend est démarré
cd backend\auth-service
mvn spring-boot:run
```

### Erreur de connexion à la base de données
```powershell
# Vérifier PostgreSQL
docker ps
# Ou
.\demarrer-plateforme.ps1
```

### Les fichiers ne s'ouvrent pas
- Vérifiez que Microsoft Excel est installé
- Ou utilisez LibreOffice Calc comme alternative

---

## 🎉 Conclusion

Si tous les tests passent ✅, votre système d'import/export Excel est **100% fonctionnel** !

**Prochaines étapes :**
1. Intégrer dans l'interface web (frontend React)
2. Ajouter des validations supplémentaires
3. Créer des rapports d'import détaillés
4. Implémenter l'import planifié automatique

---

**Date du test :** _________________

**Testé par :** _________________

**Résultat global :** ☐ PASS ☐ FAIL

**Commentaires :**
_________________________________________________________________
_________________________________________________________________
_________________________________________________________________

