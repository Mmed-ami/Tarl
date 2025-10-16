# 🚀 START HERE - Import/Export Excel

## Bienvenue ! 👋

Vous avez maintenant un **système complet d'import/export Excel** pour gérer vos utilisateurs TARL.

---

## ⚡ Test Rapide (2 minutes)

### Option 1 : Script Automatisé (RECOMMANDÉ)

Lancez ce script pour tester toutes les fonctionnalités automatiquement :

```powershell
.\test-import-export-rapide.ps1
```

Ce script va :
- ✅ Télécharger un template
- ✅ Créer 3 étudiants de test
- ✅ Les importer
- ✅ Exporter tous les étudiants
- ✅ Vérifier que tout fonctionne

**Durée : ~30 secondes**

---

### Option 2 : Test Manuel

#### 1️⃣ Télécharger un Template
```powershell
.\telecharger-template-excel.ps1 -Role STUDENT
```

#### 2️⃣ Remplir le Template
- Ouvrez le fichier `.xlsx` dans Excel
- Ajoutez quelques étudiants
- Sauvegardez

#### 3️⃣ Importer
```powershell
.\importer-utilisateurs-excel.ps1 -FilePath "template_import_student_*.xlsx"
```

#### 4️⃣ Vérifier
```powershell
.\afficher-users.ps1
```

---

## 📚 Documentation Complète

### Guides Disponibles

| Document | Description | Lien |
|----------|-------------|------|
| **Guide Complet** | Toutes les fonctionnalités en détail | [GUIDE_IMPORT_EXPORT_EXCEL.md](GUIDE_IMPORT_EXPORT_EXCEL.md) |
| **Tests** | Procédures de test complètes | [TEST_IMPORT_EXPORT_EXCEL.md](TEST_IMPORT_EXPORT_EXCEL.md) |
| **Résumé** | Vue d'ensemble rapide | [RESUME_IMPORT_EXPORT_EXCEL.md](RESUME_IMPORT_EXPORT_EXCEL.md) |

---

## 🛠️ Scripts PowerShell

| Script | Usage | Exemple |
|--------|-------|---------|
| `telecharger-template-excel.ps1` | Télécharge un template | `.\telecharger-template-excel.ps1 -Role STUDENT` |
| `importer-utilisateurs-excel.ps1` | Importe des utilisateurs | `.\importer-utilisateurs-excel.ps1 -FilePath "fichier.xlsx"` |
| `exporter-utilisateurs-excel.ps1` | Exporte des utilisateurs | `.\exporter-utilisateurs-excel.ps1 -Role STUDENT` |
| `test-import-export-rapide.ps1` | Test automatique complet | `.\test-import-export-rapide.ps1` |

---

## 📡 API Endpoints

### 1. Télécharger un Template
```http
GET http://localhost:8081/api/users/public/template?role=STUDENT
```

### 2. Importer des Utilisateurs
```http
POST http://localhost:8081/api/users/public/import
Content-Type: multipart/form-data

file: [fichier.xlsx]
format: excel
```

### 3. Exporter des Utilisateurs
```http
GET http://localhost:8081/api/users/public/export?format=excel&role=STUDENT
```

---

## ✅ Checklist de Démarrage

Avant de commencer, assurez-vous que :

- [ ] Le backend est démarré (`cd backend\auth-service && mvn spring-boot:run`)
- [ ] PostgreSQL est accessible
- [ ] Vous êtes dans le dossier racine du projet
- [ ] PowerShell est ouvert

---

## 🎯 Cas d'Usage Courants

### Importer 100 Nouveaux Étudiants

```powershell
# 1. Télécharger le template
.\telecharger-template-excel.ps1 -Role STUDENT

# 2. Ouvrir dans Excel et remplir 100 lignes
# (fichier: template_import_student_[date].xlsx)

# 3. Importer
.\importer-utilisateurs-excel.ps1 -FilePath "template_import_student_[date].xlsx"
```

### Exporter tous les Enseignants

```powershell
.\exporter-utilisateurs-excel.ps1 -Role TEACHER -Format excel
```

### Modifier des Utilisateurs en Masse

```powershell
# 1. Exporter
.\exporter-utilisateurs-excel.ps1 -Role STUDENT

# 2. Modifier dans Excel
# 3. Réimporter (à implémenter : mise à jour au lieu de création)
```

---

## 📊 Format des Fichiers

### Pour les ÉTUDIANTS

Les colonnes requises :
- Email
- Mot de passe
- Prénom
- Nom
- Classe (CE1 à CE6)
- École
- Date de naissance (YYYY-MM-DD)
- Téléphone parent
- Email parent

**Exemple :**
```
alami@tarl.ma, alami2025!, Ahmed, Alami, CE3, École Atlas, 2015-03-15, +212600000000, parent@email.com
```

### Pour les ENSEIGNANTS

Les colonnes requises :
- Email
- Mot de passe
- Prénom
- Nom
- Matière
- École
- Téléphone
- Années d'expérience

### Pour les ADMINISTRATEURS

Les colonnes requises :
- Email
- Mot de passe
- Prénom
- Nom
- Département
- Niveau d'accès (SUPER_ADMIN, ADMIN, STANDARD)

---

## ⚠️ Points Importants

### ✅ À Faire
- Utiliser les templates fournis
- Vérifier les emails (doivent être uniques)
- Respecter le format de date : `YYYY-MM-DD`
- Utiliser uniquement les classes CE1 à CE6

### ❌ À Éviter
- Ne pas modifier les en-têtes des colonnes
- Ne pas utiliser de classes autres que CE1-CE6
- Ne pas laisser l'email vide
- Ne pas dupliquer les emails

---

## 🐛 Dépannage

### Le service ne répond pas
```powershell
cd backend\auth-service
mvn spring-boot:run
```

### Erreur "Email déjà existant"
- Vérifiez qu'il n'y a pas de doublons dans votre fichier
- Vérifiez que l'email n'existe pas déjà en base

### Les dates ne s'importent pas
- Utilisez le format `YYYY-MM-DD`
- Exemple : `2015-03-15` pour le 15 mars 2015

### Le fichier ne s'importe pas
- Vérifiez que c'est bien un fichier Excel (.xlsx) ou CSV (.csv)
- Vérifiez que les en-têtes correspondent au template

---

## 🎓 Tutoriel Vidéo (Étapes)

### 1. Télécharger le Template
![Étape 1](docs/images/import-step1.png)

### 2. Remplir dans Excel
![Étape 2](docs/images/import-step2.png)

### 3. Importer
![Étape 3](docs/images/import-step3.png)

### 4. Vérifier
![Étape 4](docs/images/import-step4.png)

---

## 🚀 Prochaines Étapes

Après avoir testé l'import/export :

1. **Intégration Frontend** - Ajouter des boutons Import/Export dans l'interface web
2. **Validation Avancée** - Règles métier personnalisées
3. **Rapports** - Export des statistiques et analyses
4. **Planification** - Imports automatiques planifiés

---

## 💬 Besoin d'Aide ?

- 📖 Consultez `GUIDE_IMPORT_EXPORT_EXCEL.md` pour plus de détails
- 🧪 Lancez `.\test-import-export-rapide.ps1` pour un test automatique
- 🔍 Vérifiez les logs du service auth-service pour les erreurs

---

## ✅ Vous êtes prêt !

Lancez maintenant :

```powershell
.\test-import-export-rapide.ps1
```

Et découvrez toute la puissance de votre nouveau système d'import/export ! 🎉

---

**Créé le :** 9 octobre 2025  
**Version :** 1.0.0  
**Status :** ✅ Opérationnel et testé

