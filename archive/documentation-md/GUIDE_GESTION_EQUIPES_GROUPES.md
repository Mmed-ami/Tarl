# 🎓 Guide Rapide : Gestion des Équipes et Groupes TARL

## 🚀 Démarrage Rapide

### Accès à la Fonctionnalité
1. Connectez-vous avec un compte **ADMINISTRATEUR**
2. Accédez au **Dashboard Admin**
3. Cliquez sur l'onglet **"Gestion des équipes"**

## 📑 Deux Sections Principales

### 1. 🎓 Équipes Pédagogiques

**But**: Gérer les affectations de professeurs par niveau (CE1 à CE6)

#### Que pouvez-vous faire ?
- ✅ Voir tous les professeurs assignés à chaque niveau
- ✅ Voir les 3 matières: **Mathématiques**, **Français**, **Arabe**
- ✅ Modifier l'affectation des professeurs
- ✅ Voir le nombre de classes et d'élèves par niveau

#### Comment modifier une équipe ?
1. Trouvez la carte du niveau concerné (ex: CE3)
2. Cliquez sur le bouton **"Modifier"**
3. Sélectionnez le nouvel enseignant pour chaque matière
4. Cliquez sur **"Enregistrer les modifications"**

### 2. 👥 Groupes TARL

**But**: Gérer l'affectation des élèves aux groupes de niveau

#### Que pouvez-vous faire ?
- ✅ Voir tous les groupes TARL de la plateforme
- ✅ Filtrer par niveau (CE1, CE2, etc.)
- ✅ Voir les élèves dans chaque groupe
- ✅ Ajouter des élèves à un groupe
- ✅ Retirer des élèves d'un groupe
- ✅ Voir les statistiques (capacité, progression)

#### Comment ajouter un élève à un groupe ?
1. Trouvez le groupe concerné
2. Cliquez sur **"+ Ajouter"**
3. Recherchez l'élève dans la liste
4. Sélectionnez l'élève
5. (Optionnel) Entrez un score d'entrée
6. Cliquez sur **"Assigner l'élève"**

#### Comment retirer un élève d'un groupe ?
1. Trouvez le groupe concerné
2. Cliquez sur **"▶ Voir les élèves"**
3. Trouvez l'élève dans la liste
4. Cliquez sur **"Retirer"**
5. Confirmez l'action

## 📊 Informations Affichées

### Pour Chaque Niveau (Équipes)
```
📐 Mathématiques : Prof. [Nom]
📖 Français      : Prof. [Nom]
📝 Arabe         : Prof. [Nom]

Classes : 4    Élèves : 120
```

### Pour Chaque Groupe (TARL)
```
📚 Nom du Groupe
🎯 Niveau : CE3
📘 Matière : Mathématiques
👨‍🏫 Enseignant : M. Alami

Capacité : 12 / 15 élèves (80%)

📋 Liste des Élèves :
- Ahmed Bennani (ahmed.bennani@....) 
  Score: 75 • Progrès: 45%
- Fatima Idrissi (fatima.idrissi@....)
  Score: 82 • Progrès: 60%
...
```

## 🎨 Codes Couleur

### Par Niveau
- 🟢 **CE1** : Vert
- 🟠 **CE2** : Orange
- 🟡 **CE3** : Jaune
- 🔵 **CE4** : Bleu
- 🟣 **CE5** : Violet
- 🌸 **CE6** : Rose

### Par Statut de Groupe
- 🟢 **ACTIVE** : Groupe actif
- ⚪ **INACTIVE** : Groupe inactif

### Par Taux de Remplissage
- 🟢 **< 70%** : Barre verte (places disponibles)
- 🟡 **70-90%** : Barre jaune (presque complet)
- 🔴 **> 90%** : Barre rouge (groupe complet)

## 🔍 Filtres et Recherche

### Filtrer les Groupes par Niveau
1. Dans l'onglet "Groupes TARL"
2. Cliquez sur un niveau (CE1, CE2, etc.)
3. Ou cliquez sur "Tous les niveaux"

### Rechercher un Élève (lors de l'assignation)
1. Dans la modal d'assignation
2. Tapez dans le champ de recherche :
   - Nom de famille
   - Prénom
   - Email
3. La liste se filtre automatiquement

## 📈 Statistiques en Temps Réel

### Vue Globale des Équipes
- **Total Classes** : Nombre total de classes
- **Total Élèves** : Nombre total d'élèves
- **Enseignants Affectés** : Nombre de professeurs

### Vue Globale des Groupes
- **Groupes** : Nombre de groupes (par niveau)
- **Élèves assignés** : Total d'élèves dans les groupes
- **Groupes actifs** : Groupes en cours d'utilisation
- **Places disponibles** : Capacité restante

## ⚠️ Points d'Attention

### Lors de la Modification d'Équipe
- ⚠️ Le changement affecte **toutes les classes** du niveau
- ⚠️ Les élèves verront le nouveau professeur immédiatement
- ✅ Une notification confirme la mise à jour

### Lors de l'Assignation d'Élève
- ⚠️ Vérifiez que le groupe a de la place
- ⚠️ Un élève peut être dans plusieurs groupes (différentes matières)
- ⚠️ Le retrait d'un élève change son statut à "TRANSFERRED"
- ✅ Une notification confirme l'action

## 🆘 Résolution de Problèmes

### "Impossible de charger les équipes"
➡️ **Solution** : Vérifiez que le backend est démarré

### "Impossible de charger les groupes TARL"
➡️ **Solution** : 
1. Vérifiez votre connexion
2. Vérifiez que vous êtes bien connecté en tant qu'ADMIN
3. Rechargez la page

### "Le groupe est complet"
➡️ **Solution** :
1. Vérifiez la capacité du groupe
2. Retirez un élève si nécessaire
3. Ou choisissez un autre groupe

### "L'élève est déjà dans ce groupe"
➡️ **Solution** : L'élève est déjà assigné, pas besoin de le réassigner

## 💡 Conseils d'Utilisation

### 🎯 Bonne Pratique 1 : Organisation
- Organisez les groupes par niveau de compétence
- Maintenez une capacité équilibrée (10-15 élèves/groupe)

### 🎯 Bonne Pratique 2 : Suivi
- Consultez régulièrement la progression des élèves
- Réévaluez les groupes périodiquement

### 🎯 Bonne Pratique 3 : Communication
- Informez les enseignants des changements d'équipe
- Communiquez avec les élèves sur leur assignation

## 📱 Raccourcis Clavier

| Touche | Action |
|--------|--------|
| `Échap` | Fermer une modale |
| `Tab` | Naviguer entre les champs |
| `Entrée` | Valider un formulaire |

## 🔄 Workflow Typique

### Scénario 1 : Changement de Professeur
```
1. Aller dans "Équipes Pédagogiques"
2. Trouver le niveau concerné
3. Cliquer sur "Modifier"
4. Sélectionner le nouveau professeur
5. Sauvegarder
6. ✅ Confirmé !
```

### Scénario 2 : Réorganisation d'un Groupe
```
1. Aller dans "Groupes TARL"
2. Filtrer par niveau
3. Trouver le groupe source
4. Retirer l'élève du groupe source
5. Trouver le groupe cible
6. Ajouter l'élève au groupe cible
7. ✅ Terminé !
```

### Scénario 3 : Création d'une Nouvelle Configuration
```
1. Constituer de nouveaux groupes (via interface enseignant)
2. Affecter les professeurs par niveau
3. Assigner les élèves aux groupes appropriés
4. Vérifier les statistiques
5. ✅ Configuration complète !
```

## 📞 Besoin d'Aide ?

Si vous rencontrez un problème :
1. Consultez la section **"Résolution de Problèmes"** ci-dessus
2. Vérifiez le rapport détaillé : `RAPPORT_GESTION_EQUIPES_ET_GROUPES.md`
3. Consultez les logs dans la console (F12)

---

**Version** : 1.0  
**Date** : 11 octobre 2025  
**Statut** : ✅ Fonctionnel et prêt à l'emploi

