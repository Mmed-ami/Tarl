# 🚀 Guide Rapide - Équipes Pédagogiques

> **Accès rapide** : http://localhost:3001/dashboard/equipes

---

## 📍 Comment accéder à la page

### Méthode 1 : Via le Dashboard Admin

1. **Connectez-vous** avec un compte admin
   - Email : `admin@tarl.ma`
   - Mot de passe : `admin123`

2. **Cliquez** sur l'onglet **"Équipes"** dans la navigation

3. La page s'affiche automatiquement !

### Méthode 2 : URL directe

Accédez directement à : `http://localhost:3001/dashboard/equipes`

---

## 🎯 Que faire sur cette page

### 👀 Visualiser les équipes

```
┌─────────────────────┐
│ Sidebar Gauche      │  ← Cliquez sur un niveau (CE1 à CE6)
├─────────────────────┤
│ ✓ CE1 (5 classes)   │  
│   CE2 (5 classes)   │
│   CE3 (4 classes)   │
│   CE4 (4 classes)   │
│   CE5 (4 classes)   │
│   CE6 (4 classes)   │
└─────────────────────┘
```

### ✏️ Modifier une affectation

1. **Sélectionnez** un niveau dans la sidebar
2. **Cliquez** sur "Modifier" à côté d'une matière
3. **Choisissez** un enseignant dans la liste déroulante
4. **Validez** la modification

### 📊 Voir les statistiques

En bas de la sidebar, vous verrez :
- Total de classes
- Total d'élèves
- Nombre d'enseignants

---

## 🔧 Démarrage rapide

### Étape 1 : Démarrer le backend
```bash
cd backend/auth-service
mvn spring-boot:run
```

### Étape 2 : Démarrer le frontend
```bash
cd frontend
npm start
```

### Étape 3 : Accéder à la page
```
http://localhost:3001/dashboard/equipes
```

---

## 🧪 Tester la liaison

### Option 1 : Avec le script automatique
```bash
# Windows
tester-liaison-equipes.bat

# PowerShell
.\tester-liaison-equipes.ps1
```

### Option 2 : Test manuel via curl

1. **Connexion** :
```bash
curl -X POST http://localhost:8081/api/auth/login \
  -H "Content-Type: application/json" \
  -d "{\"email\":\"admin@tarl.ma\",\"password\":\"admin123\"}"
```

2. **Récupérer les équipes** :
```bash
curl http://localhost:8081/api/teams \
  -H "Authorization: Bearer {TOKEN}"
```

---

## 📊 Structure des données

### Chaque équipe contient :

```json
{
  "level": "CE1",
  "academicYear": "2024-2025",
  "numberOfClasses": 5,
  "numberOfStudents": 125,
  "classNames": ["1APG-1", "1APG-2", "1APG-3", "1APG-4", "1APG-5"],
  
  "mathTeacher": {
    "id": 1,
    "firstName": "Rachid",
    "lastName": "Bennani",
    "email": "rachid.bennani-teacher@tarl.ma",
    "subject": "Mathématiques"
  },
  
  "frenchTeacher": { ... },
  "arabicTeacher": { ... }
}
```

---

## 🎨 Aperçu de l'interface

```
╔══════════════════════════════════════════════════════════════╗
║                    🎓 ÉQUIPES PÉDAGOGIQUES                   ║
║                       Année 2024-2025                        ║
╠═════════════════╦════════════════════════════════════════════╣
║                 ║  CE1 - Niveau 1                            ║
║   SIDEBAR       ║  125 élèves au total                       ║
║                 ║  📚 5 Classes: 1APG-1, 1APG-2, ...        ║
║  ┌───────────┐  ║                                            ║
║  │ CE1    ✓  │  ║  👨‍🏫 Équipe Pédagogique                  ║
║  │ 5 classes │  ║  ─────────────────────────────────────     ║
║  │ 125 élèves│  ║                                            ║
║  └───────────┘  ║  🔢 Mathématiques                         ║
║                 ║     Rachid Bennani                         ║
║  ┌───────────┐  ║     rachid.bennani-teacher@tarl.ma        ║
║  │ CE2       │  ║     [Modifier]                             ║
║  │ 5 classes │  ║                                            ║
║  └───────────┘  ║  📚 Français                              ║
║                 ║     Loubna Alami                           ║
║  ┌───────────┐  ║     loubna.alami-teacher@tarl.ma          ║
║  │ CE3       │  ║     [Modifier]                             ║
║  │ 4 classes │  ║                                            ║
║  └───────────┘  ║  ✍️ Arabe                                ║
║                 ║     Hanane Elidrissi                       ║
║  [...]          ║     hanane.elidrissi-teacher@tarl.ma      ║
║                 ║     [Modifier]                             ║
║                 ║                                            ║
║  📊 Stats       ║  ℹ️ À propos de l'équipe pédagogique :   ║
║  • 26 classes   ║  Chaque niveau dispose de 3 professeurs   ║
║  • 650 élèves   ║  principaux qui enseignent dans toutes    ║
║  • 18 profs     ║  les classes du niveau.                   ║
║                 ║                                            ║
╚═════════════════╩════════════════════════════════════════════╝
```

---

## 🔄 Flux d'utilisation typique

### Scénario 1 : Voir les équipes
```
1. Se connecter en admin
2. Aller sur /dashboard/equipes
3. Parcourir les niveaux dans la sidebar
4. Voir les détails de chaque équipe
```

### Scénario 2 : Modifier un enseignant
```
1. Sélectionner un niveau (ex: CE1)
2. Cliquer sur "Modifier" pour Mathématiques
3. Choisir un nouvel enseignant
4. Cliquer sur "Valider"
5. ✅ Modification enregistrée !
```

### Scénario 3 : Consulter les statistiques
```
1. Regarder la sidebar
2. Voir le nombre total de classes
3. Voir le nombre total d'élèves
4. Voir le nombre d'enseignants par niveau
```

---

## 🐛 Résolution de problèmes

### Problème : La page ne charge pas

**Solutions :**
1. Vérifiez que le backend est démarré (port 8081)
2. Vérifiez que le frontend est démarré (port 3001)
3. Vérifiez votre token d'authentification

```bash
# Tester le backend
curl http://localhost:8081/api/health

# Tester le frontend
curl http://localhost:3001
```

### Problème : Aucune équipe affichée

**Solutions :**
1. Vérifiez que la table `level_teams` existe
2. Vérifiez que des données sont présentes

```sql
SELECT * FROM level_teams;
```

3. Exécutez le script de création si nécessaire :
```bash
psql -h localhost -U tarl_user -d tarl_users -f create_level_teams.sql
```

### Problème : Erreur 401 (Non autorisé)

**Solutions :**
1. Reconnectez-vous
2. Vérifiez que votre token n'est pas expiré
3. Effacez le localStorage et reconnectez-vous

```javascript
// Dans la console du navigateur
localStorage.clear();
location.reload();
```

### Problème : Impossible de modifier

**Solutions :**
1. Vérifiez que vous êtes connecté en tant qu'admin
2. Vérifiez que l'enseignant sélectionné existe
3. Regardez la console pour les erreurs

---

## 📚 Documentation complète

- **Architecture** : `LIAISON_EQUIPES_PEDAGOGIQUES_COMPLETE.md`
- **Rapport** : `RAPPORT_AFFECTATIONS_EQUIPES.md`
- **Guide détaillé** : `GUIDE_EQUIPES_CLASSES.md`

---

## 🎯 Points clés à retenir

✅ **URL** : `http://localhost:3001/dashboard/equipes`  
✅ **Accès** : Admin uniquement  
✅ **Données** : Table `level_teams` dans `tarl_users`  
✅ **API** : `http://localhost:8081/api/teams`  
✅ **6 niveaux** : CE1 à CE6  
✅ **3 matières** : Maths, Français, Arabe  

---

## 🚀 Prêt à utiliser !

La liaison est **complète et fonctionnelle**. Vous pouvez maintenant :

1. ✅ Voir toutes les équipes pédagogiques
2. ✅ Modifier les affectations des enseignants
3. ✅ Consulter les statistiques par niveau
4. ✅ Gérer les 6 niveaux (CE1 à CE6)

**Bonne utilisation !** 🎉

---

*Dernière mise à jour : 11 octobre 2025*

