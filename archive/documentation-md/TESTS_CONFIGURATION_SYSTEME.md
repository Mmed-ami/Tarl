# 🧪 Tests - Configuration Système

## Plan de Tests

### ✅ Tests Fonctionnels

#### Test 1 : Accès à la Page
**Objectif :** Vérifier que la page est accessible

**Étapes :**
1. Démarrer l'application : `http://localhost:3001`
2. Se connecter en tant qu'administrateur
3. Accéder au dashboard
4. Cliquer sur l'onglet "Système" ou naviguer vers `/dashboard/systeme`

**Résultat attendu :**
- ✅ Page charge sans erreur
- ✅ En-tête "Configuration Système" visible
- ✅ Toutes les sections sont accessibles

**Statut :** [ ] À tester

---

#### Test 2 : Vue d'Ensemble
**Objectif :** Vérifier l'affichage des statistiques système

**Étapes :**
1. Accéder à la section "Vue d'ensemble"
2. Observer les 4 cartes principales
3. Vérifier les graphiques de ressources

**Résultat attendu :**
- ✅ Statut serveur affiché (En ligne/Hors ligne)
- ✅ Statut BDD affiché (Connectée/Déconnectée)
- ✅ Uptime affiché avec pourcentage
- ✅ Nombre d'utilisateurs actifs affiché
- ✅ Informations système complètes
- ✅ Barres de progression des ressources

**Vérifications :**
```javascript
- Statut serveur : "online" ou "offline"
- Statut BDD : "connected" ou "disconnected"
- Uptime : format "XX.X%"
- Utilisateurs actifs : nombre >= 0
```

**Statut :** [ ] À tester

---

#### Test 3 : Paramètres
**Objectif :** Tester les commutateurs de configuration

**Étapes :**
1. Accéder à la section "Paramètres"
2. Tester chaque commutateur

**Tests individuels :**

**3.1 - Mode Maintenance**
```
1. Cliquer sur le commutateur "Mode Maintenance"
2. Vérifier l'alerte de confirmation
3. Désactiver le mode maintenance
4. Vérifier l'alerte de désactivation
```
**Résultat attendu :**
- ✅ Commutateur bascule visuellement
- ✅ Alerte "Mode maintenance activé/désactivé" s'affiche
- ✅ État persiste (simulé)

**3.2 - Sauvegardes Automatiques**
```
État : Actuellement activé (vert)
```
**Résultat attendu :**
- ✅ Commutateur affiché en position ON
- ✅ Couleur verte visible

**3.3 - Notifications Email**
```
État : Actuellement activé (vert)
```
**Résultat attendu :**
- ✅ Commutateur affiché en position ON
- ✅ Couleur verte visible

**3.4 - Logs Détaillés**
```
État : Actuellement désactivé (gris)
```
**Résultat attendu :**
- ✅ Commutateur affiché en position OFF
- ✅ Couleur grise visible

**Statut :** [ ] À tester

---

#### Test 4 : Alertes
**Objectif :** Vérifier le système d'alertes

**Étapes :**
1. Accéder à la section "Alertes"
2. Observer les alertes actives

**Scénario 1 : Aucune alerte**
```
Résultat attendu :
- ✅ Icône ✅ affichée
- ✅ Message "Aucune Alerte Active"
- ✅ Texte "Le système fonctionne normalement"
```

**Scénario 2 : Alertes présentes**
```
Résultat attendu :
- ✅ Liste des alertes affichée
- ✅ Couleur selon le niveau (rouge/jaune/bleu)
- ✅ Horodatage visible
- ✅ Bouton "Résoudre" présent
```

**Types d'alertes à vérifier :**
- 🔴 Critique : Bordure rouge, fond rouge clair
- 🟡 Avertissement : Bordure jaune, fond jaune clair
- 🔵 Info : Bordure bleue, fond bleu clair

**Statut :** [ ] À tester

---

#### Test 5 : Journaux (Logs)
**Objectif :** Tester le système de logs

**Étapes :**
1. Accéder à la section "Journaux"
2. Vérifier l'affichage des logs
3. Tester les filtres

**5.1 - Affichage Initial**
```
Résultat attendu :
- ✅ Liste de logs affichée
- ✅ Chaque log a : icône, service, timestamp, message
- ✅ Statistiques en bas (Erreurs/Avertissements/Infos)
```

**5.2 - Filtrage par Niveau**
```
1. Sélectionner "Erreurs" dans le menu déroulant
   → Résultat : Seuls les logs ERROR visibles

2. Sélectionner "Avertissements"
   → Résultat : Seuls les logs WARNING visibles

3. Sélectionner "Informations"
   → Résultat : Seuls les logs INFO visibles

4. Sélectionner "Tous les niveaux"
   → Résultat : Tous les logs visibles
```

**5.3 - Recherche Textuelle**
```
1. Taper "système" dans la barre de recherche
   → Résultat : Logs contenant "système" affichés

2. Taper "database"
   → Résultat : Logs du service DATABASE affichés

3. Effacer la recherche
   → Résultat : Tous les logs réaffichés
```

**5.4 - Actualisation**
```
1. Cliquer sur "🔄 Actualiser"
   → Résultat : Logs rechargés
   → Animation de chargement visible

2. Attendre 30 secondes
   → Résultat : Nouveau log généré automatiquement
```

**5.5 - Génération Manuelle**
```
1. Cliquer sur "➕ Nouveau Log"
   → Résultat : Nouveau log ajouté en haut de la liste
```

**Statut :** [ ] À tester

---

#### Test 6 : Actions Système
**Objectif :** Tester les actions disponibles

**6.1 - Sauvegarde Manuelle**
```
Étapes :
1. Cliquer sur "💾 Sauvegarde Manuelle"
2. Observer l'indicateur de chargement
3. Attendre l'alerte de confirmation

Résultat attendu :
- ✅ Bouton désactivé pendant le traitement
- ✅ Animation de chargement visible
- ✅ Alerte "✅ Sauvegarde déclenchée avec succès !"
- ✅ Date mise à jour dans Vue d'ensemble
```

**6.2 - Mode Maintenance (Action)**
```
Étapes :
1. Cliquer sur "🔧 Mode Maintenance"
2. Vérifier l'alerte

Résultat attendu :
- ✅ Alerte de confirmation affichée
- ✅ État du mode basculé
```

**6.3 - Actualiser les Données**
```
Étapes :
1. Cliquer sur "🔄 Actualiser les Données"
2. Observer le rechargement

Résultat attendu :
- ✅ Statistiques rechargées
- ✅ Animation rapide visible
```

**6.4 - Redémarrer l'Interface**
```
Étapes :
1. Cliquer sur "🔃 Redémarrer l'Interface"

Résultat attendu :
- ✅ Page se recharge complètement
- ✅ Session préservée
```

**Statut :** [ ] À tester

---

#### Test 7 : Export des Données
**Objectif :** Tester les fonctionnalités d'export

**7.1 - Export JSON**
```
Étapes :
1. Sélectionner "JSON" dans le menu Format
2. Cliquer sur "📥 Exporter les Données Système"

Résultat attendu :
- ✅ Fichier téléchargé : system-data-YYYY-MM-DD.json
- ✅ Alerte "✅ Export réussi !"
- ✅ Fichier contient les données système structurées
```

**7.2 - Export CSV**
```
Étapes :
1. Sélectionner "CSV" dans le menu Format
2. Cliquer sur "📥 Exporter les Données Système"

Résultat attendu :
- ✅ Fichier téléchargé : system-data-YYYY-MM-DD.csv
- ✅ Alerte "✅ Export réussi !"
- ✅ Fichier lisible dans Excel/Calc
```

**7.3 - Export XLSX**
```
Étapes :
1. Sélectionner "Excel (XLSX)" dans le menu Format
2. Cliquer sur "📥 Exporter les Données Système"

Résultat attendu :
- ✅ Fichier téléchargé : system-data-YYYY-MM-DD.xlsx
- ✅ Alerte "✅ Export réussi !"
- ✅ Fichier ouvrable dans Excel
```

**7.4 - Export PDF**
```
Étapes :
1. Sélectionner "PDF" dans le menu Format
2. Cliquer sur "📥 Exporter les Données Système"

Résultat attendu :
- ✅ Fichier téléchargé : system-data-YYYY-MM-DD.pdf
- ✅ Alerte "✅ Export réussi !"
- ✅ Fichier lisible dans un lecteur PDF
```

**Statut :** [ ] À tester

---

### 🎨 Tests d'Interface

#### Test 8 : Responsive Design
**Objectif :** Vérifier l'adaptabilité de l'interface

**Étapes :**
1. Tester sur écran large (> 1920px)
2. Tester sur écran moyen (1366px)
3. Tester sur tablette (768px)
4. Tester sur mobile (375px)

**Résultat attendu :**
- ✅ Grilles s'adaptent automatiquement
- ✅ Navigation accessible sur tous les écrans
- ✅ Textes lisibles
- ✅ Boutons cliquables

**Statut :** [ ] À tester

---

#### Test 9 : Animations
**Objectif :** Vérifier les animations Framer Motion

**Vérifications :**
- ✅ Transition douce lors du changement d'onglet
- ✅ Fade-in lors du chargement initial
- ✅ Animations des boutons au survol
- ✅ Pulsation du statut serveur

**Statut :** [ ] À tester

---

#### Test 10 : Accessibilité
**Objectif :** Vérifier l'accessibilité de l'interface

**Vérifications :**
- ✅ Contraste des couleurs suffisant
- ✅ Textes alt sur les images/icônes
- ✅ Navigation au clavier possible
- ✅ Focus visible sur les éléments interactifs

**Statut :** [ ] À tester

---

### 🔒 Tests de Sécurité

#### Test 11 : Permissions
**Objectif :** Vérifier les restrictions d'accès

**11.1 - Accès Admin**
```
Utilisateur : admin@tarl.com
Rôle : ADMIN

Résultat attendu :
- ✅ Accès complet à la page
- ✅ Toutes les fonctionnalités disponibles
```

**11.2 - Accès Enseignant**
```
Utilisateur : teacher@tarl.com
Rôle : TEACHER

Résultat attendu :
- ❌ Pas d'accès à /dashboard/systeme
- ✅ Redirection ou message d'erreur
```

**11.3 - Accès Étudiant**
```
Utilisateur : student@tarl.com
Rôle : STUDENT

Résultat attendu :
- ❌ Pas d'accès à /dashboard/systeme
- ✅ Redirection ou message d'erreur
```

**Statut :** [ ] À tester

---

### ⚡ Tests de Performance

#### Test 12 : Chargement Initial
**Objectif :** Mesurer le temps de chargement

**Métriques :**
- Temps de chargement initial : < 2 secondes
- Temps de transition entre onglets : < 300ms
- Temps de réponse API : < 1 seconde

**Outil :** Chrome DevTools > Network

**Statut :** [ ] À tester

---

#### Test 13 : Mémoire
**Objectif :** Vérifier l'utilisation de la mémoire

**Étapes :**
1. Ouvrir Chrome DevTools > Performance
2. Enregistrer une session de 2 minutes
3. Analyser l'utilisation mémoire

**Résultat attendu :**
- ✅ Pas de fuite mémoire détectée
- ✅ Utilisation mémoire stable

**Statut :** [ ] À tester

---

### 🔄 Tests d'Intégration

#### Test 14 : API Backend
**Objectif :** Vérifier l'intégration avec le backend

**14.1 - API Disponible**
```
Endpoint : http://localhost:8081/api/users/public/all

Test :
1. Vérifier que l'API répond
2. Vérifier le format des données

Résultat attendu :
- ✅ Status 200
- ✅ Données JSON valides
- ✅ Liste d'utilisateurs retournée
```

**14.2 - API Indisponible (Fallback)**
```
Test :
1. Arrêter le backend
2. Accéder à la page Configuration Système
3. Observer le comportement

Résultat attendu :
- ✅ Page se charge avec données simulées
- ✅ Pas d'erreur fatale
- ✅ Message dans console : "Erreur lors de..."
```

**Statut :** [ ] À tester

---

### 🐛 Tests de Gestion d'Erreurs

#### Test 15 : Erreurs Réseau
**Objectif :** Tester la robustesse face aux erreurs

**15.1 - Timeout API**
```
Scénario : API met trop de temps à répondre

Résultat attendu :
- ✅ Fallback activé automatiquement
- ✅ Données par défaut affichées
- ✅ Message d'erreur dans console
```

**15.2 - Données Corrompues**
```
Scénario : API retourne des données invalides

Résultat attendu :
- ✅ Validation des données
- ✅ Affichage de données par défaut si invalide
- ✅ Log d'erreur approprié
```

**Statut :** [ ] À tester

---

## 📋 Checklist Complète

### Tests Fonctionnels
- [ ] Test 1 : Accès à la Page
- [ ] Test 2 : Vue d'Ensemble
- [ ] Test 3 : Paramètres
- [ ] Test 4 : Alertes
- [ ] Test 5 : Journaux (Logs)
- [ ] Test 6 : Actions Système
- [ ] Test 7 : Export des Données

### Tests Interface
- [ ] Test 8 : Responsive Design
- [ ] Test 9 : Animations
- [ ] Test 10 : Accessibilité

### Tests Sécurité
- [ ] Test 11 : Permissions

### Tests Performance
- [ ] Test 12 : Chargement Initial
- [ ] Test 13 : Mémoire

### Tests Intégration
- [ ] Test 14 : API Backend

### Tests Erreurs
- [ ] Test 15 : Erreurs Réseau

---

## 🚀 Exécution des Tests

### Prérequis
```bash
# 1. Démarrer le backend
cd backend/auth-service
mvn spring-boot:run

# 2. Démarrer le frontend
cd frontend
npm start

# 3. Accéder à l'application
http://localhost:3001
```

### Ordre d'Exécution Recommandé
```
1. Tests Fonctionnels (1-7)
2. Tests Interface (8-10)
3. Tests Sécurité (11)
4. Tests Performance (12-13)
5. Tests Intégration (14)
6. Tests Erreurs (15)
```

---

## 📊 Rapport de Tests

### Template de Rapport

```markdown
# Rapport de Tests - Configuration Système

**Date :** [DATE]
**Testeur :** [NOM]
**Version :** 1.0

## Résultats

### Tests Réussis
- ✅ Test 1 : Accès à la Page
- ✅ Test 2 : Vue d'Ensemble
- ...

### Tests Échoués
- ❌ Test X : [Nom]
  - Description de l'erreur
  - Étapes pour reproduire
  - Captures d'écran

### Tests Non Exécutés
- ⏭️ Test Y : [Raison]

## Bugs Identifiés
1. [BUG-001] : Description
2. [BUG-002] : Description

## Recommandations
1. [REC-001] : Amélioration suggérée
2. [REC-002] : Amélioration suggérée

## Conclusion
[Résumé global des tests]
```

---

## 🔧 Débogage

### Outils Recommandés
- **Chrome DevTools** : Console, Network, Performance
- **React DevTools** : Inspection des composants
- **Redux DevTools** : Si Redux utilisé

### Logs à Vérifier
```javascript
// Console navigateur
- "Erreur lors de..." → Erreurs API
- "Chargement des..." → Chargements
- "Export réussi" → Confirmations

// Console backend
- Requêtes API entrantes
- Erreurs serveur
```

---

**Version :** 1.0  
**Date de création :** 11 octobre 2025  
**Dernière mise à jour :** 11 octobre 2025

*Tests à exécuter avant déploiement en production.*

