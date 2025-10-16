# 🚀 Guide de Test Rapide - Nouvelles Fonctionnalités

## 📝 Checklist de Test

### ✅ Préparation

1. **Démarrer les services**
```powershell
.\start-plateforme-tarl.ps1
```

2. **Se connecter en tant qu'Admin**
- Email : `admin@tarl.ma`
- Mot de passe : votre mot de passe admin

3. **Accéder à la Gestion des Utilisateurs**
- Cliquer sur l'onglet "Gestion Utilisateurs"

---

## 🧪 Tests à Effectuer

### 1. 📊 Statistiques
**À vérifier :**
- [ ] Les cartes métriques s'affichent (Total, Élèves, Enseignants, Admins)
- [ ] Les chiffres sont corrects
- [ ] Les pourcentages sont calculés
- [ ] Le graphique de distribution par niveau s'affiche
- [ ] Les barres de progression sont visibles

**Résultat attendu :** Toutes les statistiques doivent correspondre à vos données réelles.

---

### 2. 🔍 Recherche et Filtres

#### Test 1 : Recherche
- [ ] Tapez un nom dans la barre de recherche
- [ ] Les résultats se filtrent en temps réel
- [ ] Effacez la recherche → tous les utilisateurs réapparaissent

#### Test 2 : Tri
- [ ] Changez le tri (Nom, Prénom, Email)
- [ ] Cliquez sur Croissant/Décroissant
- [ ] L'ordre change correctement

#### Test 3 : Filtre par niveau (Élèves)
- [ ] Allez sur "Gestion des Élèves"
- [ ] Sélectionnez un niveau (ex: CE1)
- [ ] Seuls les élèves CE1 s'affichent
- [ ] Remettez "Tous les niveaux"

---

### 3. 🎨 Vues Cartes/Tableau

#### Vue Cartes
- [ ] Par défaut, la vue cartes est active
- [ ] Les cartes affichent : avatar, nom, email, rôle, niveau
- [ ] Au survol, les boutons d'action apparaissent
- [ ] Les animations sont fluides

#### Vue Tableau
- [ ] Cliquez sur l'icône tableau (grille)
- [ ] La vue change en format tableau
- [ ] Toutes les colonnes sont visibles
- [ ] Les actions sont à droite

**Basculer** entre les deux vues plusieurs fois.

---

### 4. 📄 Pagination

#### Test avec 10 éléments par page
- [ ] Sélectionnez "10 par page"
- [ ] Si vous avez plus de 10 utilisateurs, la pagination apparaît
- [ ] Cliquez sur "Suivant" → page 2
- [ ] Cliquez sur un numéro de page → navigation directe
- [ ] Cliquez sur "Précédent" → retour page 1

#### Test avec différentes tailles
- [ ] Changez pour 25, 50, 100 par page
- [ ] Le nombre d'utilisateurs affichés change
- [ ] La pagination s'adapte

**Vérifiez :** Le compteur en bas affiche "Affichage de X à Y sur Z résultats"

---

### 5. ☑️ Sélection Multiple

#### Test 1 : Sélection individuelle
- [ ] Cochez 3 utilisateurs individuellement
- [ ] Le compteur affiche "3 sélectionné(s)"
- [ ] La barre d'outils avec "Supprimer" apparaît

#### Test 2 : Tout sélectionner
- [ ] Cliquez sur "Sélectionner tous les utilisateurs"
- [ ] Tous les utilisateurs de la page sont cochés
- [ ] Le compteur affiche le nombre total

#### Test 3 : Désélectionner
- [ ] Cliquez sur "Désélectionner"
- [ ] Toutes les cases se décochent
- [ ] La barre d'outils disparaît

---

### 6. 🔑 Réinitialisation de Mot de Passe

**IMPORTANT :** Testez sur un compte test, pas sur un vrai utilisateur !

- [ ] Créez un utilisateur de test (nom: "Test")
- [ ] Cliquez sur l'icône clé (violet) pour cet utilisateur
- [ ] Un dialog de confirmation s'ouvre
- [ ] Il affiche : "Le mot de passe sera réinitialisé à : test2025!"
- [ ] Cliquez sur "Confirmer"
- [ ] Une notification verte s'affiche : "Mot de passe réinitialisé : test2025!"
- [ ] Testez la connexion avec ce nouveau mot de passe

---

### 7. 📤 Export CSV

#### Test export élèves
- [ ] Allez sur "Gestion des Élèves"
- [ ] Cliquez sur "Exporter CSV"
- [ ] Un fichier est téléchargé : `utilisateurs_students_2025-10-07.csv`
- [ ] Ouvrez le fichier dans Excel
- [ ] Vérifiez que tous les élèves sont présents
- [ ] Les accents s'affichent correctement (UTF-8)

#### Test export avec filtre
- [ ] Filtrez par niveau CE1
- [ ] Exportez
- [ ] Seuls les élèves CE1 sont dans le fichier

---

### 8. ✏️ CRUD avec Notifications

#### Créer un utilisateur
- [ ] Cliquez sur "Ajouter un utilisateur"
- [ ] Remplissez uniquement le prénom → notification orange : "Veuillez remplir..."
- [ ] Remplissez tous les champs obligatoires
- [ ] Email invalide (ex: "test") → notification orange : "Email invalide"
- [ ] Email correct → cliquez "Ajouter"
- [ ] Notification verte : "Utilisateur [Nom] créé avec succès"
- [ ] L'utilisateur apparaît dans la liste

#### Modifier un utilisateur
- [ ] Cliquez sur l'icône crayon (jaune)
- [ ] Modifiez le prénom
- [ ] Cliquez "Sauvegarder"
- [ ] Notification verte : "Utilisateur modifié avec succès"
- [ ] Les changements sont visibles

#### Voir un utilisateur
- [ ] Cliquez sur l'icône œil (bleu)
- [ ] Un modal s'ouvre avec tous les détails
- [ ] Avatar, nom, email, rôle, niveau, école, téléphone
- [ ] Cliquez "Fermer"

#### Supprimer un utilisateur
- [ ] Cliquez sur l'icône poubelle (rouge)
- [ ] Un dialog de confirmation s'ouvre
- [ ] Message : "Êtes-vous sûr de vouloir supprimer [Nom] ?"
- [ ] Cliquez "Annuler" → rien ne se passe
- [ ] Re-cliquez sur la poubelle
- [ ] Cliquez "Confirmer"
- [ ] Notification verte : "Utilisateur supprimé avec succès"
- [ ] L'utilisateur disparaît de la liste

---

### 9. 🗑️ Suppression Multiple

**ATTENTION :** Testez sur des comptes tests uniquement !

- [ ] Créez 3 utilisateurs de test
- [ ] Cochez ces 3 utilisateurs
- [ ] Cliquez sur "Supprimer" dans la barre d'outils
- [ ] Dialog : "Êtes-vous sûr de vouloir supprimer 3 utilisateur(s) ?"
- [ ] Confirmez
- [ ] Notification : "3 utilisateur(s) supprimé(s) avec succès"
- [ ] Les 3 utilisateurs disparaissent

---

### 10. 🔔 Types de Notifications

Vous devriez avoir vu :

- [ ] **Verte (Success)** : Création, modification, suppression réussie
- [ ] **Rouge (Error)** : Erreurs de connexion, échecs d'opération
- [ ] **Orange (Warning)** : Validation échouée, champs manquants
- [ ] **Bleue (Info)** : Messages informatifs

**Testez :**
- [ ] Les notifications s'empilent correctement (créez-en plusieurs rapidement)
- [ ] Elles disparaissent après 3 secondes
- [ ] Le bouton X ferme manuellement la notification

---

## 🎯 Scénario Complet

### Scénario : Gestion d'une nouvelle promotion d'élèves

1. **Créer 5 élèves de test**
   - Noms : Test1, Test2, Test3, Test4, Test5
   - Niveau : CE1
   - Vérifiez les notifications de succès

2. **Vérifier les statistiques**
   - Le nombre d'élèves a augmenté de 5
   - CE1 affiche 5 de plus

3. **Rechercher**
   - Tapez "Test" → 5 résultats

4. **Exporter**
   - Exportez les élèves
   - Vérifiez que Test1-5 sont dans le CSV

5. **Modifier en masse**
   - Changez tous les Test à CE2 individuellement
   - Vérifiez les stats → CE2 +5, CE1 -5

6. **Nettoyer**
   - Sélectionnez tous les "Test"
   - Supprimez en masse
   - Vérifiez que les stats reviennent à la normale

---

## ✅ Résultats Attendus

### Performances
- [ ] Aucun lag avec 600+ utilisateurs
- [ ] Recherche instantanée
- [ ] Filtrage fluide
- [ ] Animations sans saccades

### Visuel
- [ ] Design cohérent et professionnel
- [ ] Couleurs distinctes par rôle
- [ ] Animations douces
- [ ] Responsive sur mobile

### Fonctionnel
- [ ] Toutes les actions fonctionnent
- [ ] Notifications appropriées
- [ ] Confirmations avant actions critiques
- [ ] Aucune erreur dans la console

---

## 🐛 Si Problème

### Erreur console
1. Ouvrez la console (F12)
2. Notez l'erreur exacte
3. Vérifiez que tous les fichiers sont présents

### Données ne s'affichent pas
1. Vérifiez l'onglet Network (F12)
2. L'API répond-elle correctement ?
3. Rechargez la page (Ctrl+F5)

### Notifications n'apparaissent pas
1. Vérifiez que ToastContainer est dans le DOM
2. Regardez en haut à droite de l'écran
3. Z-index pourrait être un problème

---

## 📊 Checklist Finale

Avant de considérer le test terminé :

- [ ] Toutes les statistiques sont correctes
- [ ] La recherche fonctionne
- [ ] Les deux vues (cartes/tableau) fonctionnent
- [ ] La pagination est fluide
- [ ] L'export CSV fonctionne
- [ ] Les notifications s'affichent correctement
- [ ] Les confirmations apparaissent
- [ ] CRUD complet fonctionne
- [ ] Sélection multiple opérationnelle
- [ ] Réinitialisation mot de passe OK
- [ ] Aucune erreur console
- [ ] Design professionnel et cohérent

---

## 🎉 Félicitations !

Si tous les tests passent, votre système de gestion des utilisateurs est maintenant **production-ready** avec toutes les fonctionnalités modernes !

---

**Durée estimée du test** : 20-30 minutes
**Niveau de difficulté** : Facile à Moyen
**Prérequis** : Avoir des utilisateurs dans la base de données

