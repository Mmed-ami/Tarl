# 🎓 Accès Rapide - Page Équipes Pédagogiques

## ⚡ Accès Immédiat

### URL de la Page
```
http://localhost:3001/dashboard/equipes
```

---

## ✅ Vérification Rapide

Lancez ce script pour vérifier que tout est prêt :
```bash
./tester-page-equipes.bat
```

ou

```powershell
./tester-page-equipes.ps1
```

---

## 🚀 Démarrage Rapide

### Si les services ne sont pas démarrés :

```bash
./demarrer-plateforme.bat
```

---

## 📖 Ce que vous verrez sur la page

### Interface à 2 panneaux

#### 🔷 **PANNEAU GAUCHE** - Sélection du niveau
- Liste des 6 niveaux (CE1 → CE6)
- Cliquez sur un niveau pour voir son équipe
- Statistiques par niveau (classes, élèves)

#### 🔷 **PANNEAU DROIT** - Détails de l'équipe
Pour le niveau sélectionné :
- 📚 Liste des classes
- 👨‍🏫 Équipe pédagogique (3 professeurs) :
  - 🔢 **Mathématiques**
  - 📚 **Français**  
  - ✍️ **Arabe**
- ✏️ Bouton "Modifier" pour changer un professeur

---

## 🎯 Fonctionnalités Principales

### 1. Consulter les équipes
✅ Voir tous les niveaux  
✅ Voir les professeurs affectés  
✅ Voir les coordonnées (email, téléphone)  
✅ Voir les statistiques

### 2. Modifier les affectations
✅ Changer un professeur de Maths  
✅ Changer un professeur de Français  
✅ Changer un professeur d'Arabe  
✅ Sauvegarde automatique

### 3. Statistiques en temps réel
✅ Nombre total de classes  
✅ Nombre total d'élèves  
✅ Nombre d'enseignants affectés

---

## 📊 Exemple de Données Affichées

### CE1 - Niveau 1
**5 classes :** 1APG-1, 1APG-2, 1APG-3, 1APG-4, 1APG-5

**Équipe Pédagogique :**
- 🔢 Mathématiques : Rachid Mamoun (rachid.mamoun-teacher@tarl.ma)
- 📚 Français : Loubna Mansouri (loubna.mansouri-teacher@tarl.ma)
- ✍️ Arabe : Hanane Mani (hanane.mani-teacher@tarl.ma)

**Statistiques :** ~150 élèves

---

## 🔧 En cas de problème

### Erreur : "Impossible de charger les équipes"

**Solution 1 :** Vérifier le backend
```bash
cd backend/auth-service
mvn spring-boot:run
```

**Solution 2 :** Vérifier le frontend
```bash
cd frontend
npm run dev
```

**Solution 3 :** Tout redémarrer
```bash
./demarrer-plateforme.bat
```

---

## 📚 Documentation Complète

Pour plus de détails, consultez :
- **`GUIDE_PAGE_EQUIPES.md`** - Guide complet d'utilisation
- **`RAPPORT_AFFECTATIONS_EQUIPES.md`** - Rapport des affectations
- **`create_level_teams.sql`** - Structure de la base de données

---

## 🎨 Aperçu de l'Interface

```
┌────────────────────────────────────────────────────────┐
│  🎓 Équipes Pédagogiques      |   CE1 - Niveau 1       │
│  Année 2024-2025              |                        │
├───────────────────────┬────────────────────────────────┤
│                       │   📚 5 Classes :               │
│  📚 CE1 - Niveau 1    │   1APG-1, 1APG-2, 1APG-3...   │
│     150 élèves        │                                │
│     5 classes         │   👨‍🏫 Équipe Pédagogique          │
│                       │                                │
│  📚 CE2 - Niveau 2    │   🔢 Mathématiques             │
│     145 élèves        │   Rachid Mamoun                │
│     5 classes         │   rachid.mamoun@tarl.ma        │
│                       │   [Modifier]                   │
│  📚 CE3 - Niveau 3    │                                │
│     ...               │   📚 Français                   │
│                       │   Loubna Mansouri              │
│  📚 CE4 - Niveau 4    │   loubna.mansouri@tarl.ma      │
│     ...               │   [Modifier]                   │
│                       │                                │
│  📚 CE5 - Niveau 5    │   ✍️ Arabe                      │
│     ...               │   Hanane Mani                  │
│                       │   hanane.mani@tarl.ma          │
│  📚 CE6 - Niveau 6    │   [Modifier]                   │
│     ...               │                                │
│                       │                                │
│  📊 Statistiques      │                                │
│  Total Classes: 30    │                                │
│  Total Élèves: 900    │                                │
│  Enseignants: 18      │                                │
└───────────────────────┴────────────────────────────────┘
```

---

## 💡 Points Clés

1. ✅ **La page existe déjà** - Tout est fonctionnel !
2. ✅ **Interface intuitive** - Design moderne avec animations
3. ✅ **Modification en temps réel** - Changements instantanés
4. ✅ **Responsive** - Fonctionne sur tous les écrans
5. ✅ **Sécurisé** - Nécessite authentification admin

---

## 🎯 Pour Commencer Maintenant

```bash
# 1. Tester les services
./tester-page-equipes.bat

# 2. Si nécessaire, démarrer les services
./demarrer-plateforme.bat

# 3. Se connecter en tant qu'admin
# http://localhost:3001/login

# 4. Accéder à la page équipes
# http://localhost:3001/dashboard/equipes

# 🎉 C'est prêt !
```

---

**Besoin d'aide ?** Consultez `GUIDE_PAGE_EQUIPES.md` pour le guide complet.

---

*Date : 12 octobre 2025*  
*Version : 1.0*

