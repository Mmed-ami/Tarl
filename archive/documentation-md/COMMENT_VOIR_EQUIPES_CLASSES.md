# 🎓 Comment voir les équipes de professeurs pour chaque classe

## 🚀 Accès rapide

### URL directe
```
http://localhost:3001/dashboard/classes
```

### Connexion requise
- 👤 **Rôle** : Administrateur
- 🔑 **Identifiants** : Utilisez votre compte administrateur

---

## 📋 Étapes d'accès

### 1️⃣ Démarrer le backend
```bash
cd backend/auth-service
mvn spring-boot:run
```
⏳ Attendez que le message "Started AuthServiceApplication" apparaisse

### 2️⃣ Démarrer le frontend
```bash
npm start
```
⏳ Le navigateur s'ouvrira automatiquement sur http://localhost:3001

### 3️⃣ Se connecter
- Cliquez sur **"Connexion"**
- Entrez vos identifiants administrateur
- Cliquez sur **"Se connecter"**

### 4️⃣ Accéder au Dashboard Classes
- Dans le menu de gauche, cliquez sur **"Classes"**
- Ou accédez directement à : http://localhost:3001/dashboard/classes

---

## 👀 Ce que vous allez voir

### Vue d'ensemble (tous les niveaux)

Pour chaque niveau (CE1, CE2, CE3, CE4, CE5, CE6), vous verrez :

#### 🟣 Carte de l'équipe pédagogique
```
┌─────────────────────────────────────────────────┐
│ 👥 Équipe Pédagogique du Niveau CE1             │
│                                     2024-2025    │
├─────────────────────────────────────────────────┤
│  🔵 Mathématiques     🟢 Français     🟠 Arabe  │
│  Ahmed Alami          Fatima Bennani  Hassan    │
│  a.alami@tarl.ma      f.bennani@...   h.e...    │
│                                                  │
│  📊 5 classe(s) • 123 élève(s)                  │
└─────────────────────────────────────────────────┘
```

#### 🏫 Classes du niveau
En dessous de l'équipe, vous verrez toutes les classes de ce niveau avec :
- Nom de la classe (ex: 1AEP1, 1AEP2, etc.)
- Nombre d'élèves / Capacité
- Barre de progression du taux d'occupation
- Boutons d'action (Modifier, Voir élèves, etc.)

### Vue détaillée (un niveau spécifique)

#### Comment y accéder
1. Dans le filtre en haut, sélectionnez un niveau (ex: CE1)
2. Ou cliquez sur une classe et le niveau sera automatiquement filtré

#### Affichage enrichi
Vous verrez une **carte agrandie de l'équipe** avec :
- 🔵 **Professeur de Mathématiques**
  - Nom complet
  - Email
  - Téléphone (si disponible)
  
- 🟢 **Professeur de Français**
  - Nom complet
  - Email
  - Téléphone (si disponible)
  
- 🟠 **Professeur d'Arabe**
  - Nom complet
  - Email
  - Téléphone (si disponible)

- 📊 **Statistiques du niveau**
  - Nombre de classes
  - Nombre d'élèves

---

## 🎯 Actions possibles

### Sur les classes
- 🔵 **Modifier** : Gérer les élèves de la classe
- 🟢 **Voir élèves** : Liste en lecture seule
- 🟡 **Verrouiller** : Bloquer les modifications
- ⚫ **Archiver** : Archiver une classe terminée

### Sur les équipes (à venir)
- Éditer les affectations d'enseignants
- Voir l'historique des changements
- Exporter les équipes en PDF

---

## 🔍 Filtres disponibles

### Filtre par niveau
```
[Tous les niveaux ▼]
```
Options : Tous / CE1 / CE2 / CE3 / CE4 / CE5 / CE6

### Filtre par statut
```
[Tous statuts ▼]
```
Options : Tous / Actives / Verrouillées / Archivées

### Recherche textuelle
```
[🔍 Rechercher (classe, enseignant)]
```
Tapez un nom de classe ou d'enseignant

### Tri
```
[Tri par défaut ▼]
```
Options :
- Par défaut (ordre alphabétique)
- Élèves (décroissant/croissant)
- Occupation (décroissant/croissant)

---

## 🎨 Guide visuel des couleurs

### Équipes pédagogiques
- 🟣 **Violet/Indigo** : Fond de la carte d'équipe
- 🔵 **Bleu** : Mathématiques
- 🟢 **Vert** : Français
- 🟠 **Orange** : Arabe

### Taux d'occupation des classes
- 🟢 **Vert** : 0-79% (Places disponibles)
- 🟠 **Orange** : 80-99% (Presque pleine)
- 🔴 **Rouge** : 100% (Pleine)

---

## 📱 Répartition des classes

| Niveau | Classes | Exemples          |
|--------|---------|-------------------|
| CE1    | 5       | 1AEP1 → 1AEP5     |
| CE2    | 4       | 2AEP1 → 2AEP4     |
| CE3    | 4       | 3AEP1 → 3AEP4     |
| CE4    | 3       | 4AEP1 → 4AEP3     |
| CE5    | 3       | 5AEP1 → 5AEP3     |
| CE6    | 5       | 6AEP1 → 6AEP5     |

**Total : 24 classes • 6 équipes pédagogiques**

---

## ⚠️ Résolution de problèmes

### Les équipes ne s'affichent pas

#### Vérification 1 : Backend démarré ?
```bash
curl http://localhost:8081/api/teams
```
✅ Si vous voyez des données JSON → Backend OK  
❌ Si erreur → Démarrez le backend

#### Vérification 2 : Données initialisées ?
```bash
initialiser-equipes.bat
```
Ce script va créer les équipes dans la base de données

#### Vérification 3 : Console du navigateur
1. Appuyez sur **F12**
2. Allez dans l'onglet **Console**
3. Cherchez des erreurs en rouge
4. Vérifiez les messages "🔄 Chargement des équipes..."

### Message "Non assigné"

Si vous voyez "Non assigné" pour un enseignant :
- Cela signifie qu'aucun enseignant n'a été affecté à cette matière pour ce niveau
- Exécutez `initialiser-equipes.bat` pour affecter automatiquement les enseignants
- Ou affectez manuellement via l'API PUT

### Erreur CORS

Si vous voyez une erreur CORS dans la console :
- Vérifiez que le backend a `@CrossOrigin(origins = "*")` sur le `TeamController`
- Redémarrez le backend

---

## 🧪 Test rapide

### Script de test automatique
```bash
tester-equipes-classes.bat
```

Ce script vérifie :
- ✅ API des équipes accessible
- ✅ Données pour chaque niveau (CE1-CE6)
- ✅ Frontend accessible

---

## 📞 Support

### En cas de problème persistant

1. **Vérifier les logs**
   - Backend : Dans le terminal où vous avez lancé `mvn spring-boot:run`
   - Frontend : Appuyez sur F12 → Console

2. **Réinitialiser les données**
   ```bash
   initialiser-equipes.bat
   ```

3. **Redémarrer les services**
   - Arrêtez le backend (Ctrl+C)
   - Arrêtez le frontend (Ctrl+C)
   - Redémarrez dans l'ordre : backend puis frontend

4. **Consulter la documentation**
   - Guide complet : `GUIDE_EQUIPES_CLASSES.md`
   - Récapitulatif : `RECAPITULATIF_EQUIPES_CLASSES.md`

---

## 🎉 Félicitations !

Vous savez maintenant comment visualiser les équipes pédagogiques pour chaque classe.

**Profitez de cette fonctionnalité pour :**
- 👥 Voir qui enseigne à chaque niveau
- 📊 Consulter les statistiques par niveau
- 📝 Planifier les affectations d'enseignants
- 🎯 Gérer efficacement vos classes

---

**Dernière mise à jour** : Octobre 2024  
**Version** : 1.0  
**Système** : Plateforme TARL

