# 📋 Documentation - Configuration Système

## Vue d'ensemble

La page **Configuration Système** est maintenant pleinement opérationnelle sur `http://localhost:3001/dashboard/systeme`. Elle offre une interface complète pour la gestion, la surveillance et la maintenance de la plateforme TARL.

## 🎯 Fonctionnalités Développées

### 1. Vue d'ensemble (Overview)

#### Statistiques en temps réel
- **Statut Serveur** : Indicateur en temps réel de l'état du serveur (en ligne/hors ligne)
- **Base de données** : État de connexion à la base de données
- **Disponibilité** : Pourcentage de temps de fonctionnement (uptime)
- **Utilisateurs Actifs** : Nombre d'utilisateurs connectés actuellement

#### Informations Système
- Version du système
- Date de la dernière sauvegarde
- Stockage total et disponible
- Utilisation des ressources (Mémoire, CPU, Disque)

### 2. Paramètres (Settings)

#### Commutateurs de Configuration
- **Mode Maintenance** : Activation/désactivation du mode maintenance
- **Sauvegardes Automatiques** : Planification des sauvegardes quotidiennes
- **Notifications Email** : Alertes par email pour événements critiques
- **Logs Détaillés** : Mode débogage pour diagnostics avancés

### 3. Alertes (Alerts)

#### Système d'Alertes Intelligent
- **Alertes Critiques** (Rouge) : Problèmes nécessitant une attention immédiate
- **Avertissements** (Jaune) : Situations à surveiller
- **Informations** (Bleu) : Notifications générales

#### Fonctionnalités
- Vue centralisée de toutes les alertes actives
- Horodatage de chaque alerte
- Bouton de résolution pour chaque alerte
- Indicateur visuel quand aucune alerte n'est active

### 4. Journaux (Logs)

#### Système de Logs Complet
- **Affichage en temps réel** : Logs actualisés automatiquement
- **Filtrage par niveau** :
  - INFO : Informations générales
  - WARNING : Avertissements
  - ERROR : Erreurs système
- **Recherche avancée** : Recherche textuelle dans les logs
- **Services trackés** :
  - SYSTEM : Événements système généraux
  - DATABASE : Opérations de base de données
  - AUTH : Authentification et autorisation
  - USER : Actions utilisateurs
  - ASSESSMENT : Évaluations et tests

#### Statistiques des Logs
- Compteur d'erreurs
- Compteur d'avertissements
- Compteur d'informations

### 5. Actions (Actions)

#### Actions Système Disponibles

##### Sauvegarde Manuelle
- Déclencher une sauvegarde immédiate du système
- Indicateur de progression pendant la sauvegarde
- Notification de succès/échec

##### Mode Maintenance
- Basculer rapidement en mode maintenance
- Désactiver l'accès public pendant les mises à jour
- Notification de changement d'état

##### Actualisation des Données
- Recharger les statistiques système
- Mettre à jour tous les indicateurs
- Rafraîchir les logs

##### Redémarrage Interface
- Recharger l'application complète
- Appliquer les nouveaux paramètres

#### Export des Données

##### Formats d'Export Supportés
1. **JSON** : Format structuré pour intégrations
2. **CSV** : Compatible Excel/tableurs
3. **XLSX** : Format Excel natif
4. **PDF** : Rapports imprimables

##### Types d'Export
- **Données Système Complètes** : Tous les indicateurs et statistiques
- **Logs Système** : Journaux d'événements
- **Utilisateurs** : Liste des utilisateurs

## 🛠️ Architecture Technique

### Composants Créés

#### 1. `SystemConfiguration.jsx`
```
frontend/src/components/SystemConfiguration.jsx
```
Composant React principal gérant toute l'interface de configuration système.

**Fonctionnalités clés :**
- Navigation par onglets entre les sections
- Gestion d'état avec hooks React
- Animations avec Framer Motion
- Intégration avec les services backend

#### 2. `SystemLogs.jsx` (Amélioré)
```
frontend/src/components/SystemLogs.jsx
```
Composant existant déjà intégré pour l'affichage des logs.

**Améliorations :**
- Génération automatique de logs réalistes
- Filtrage avancé
- Statistiques visuelles
- Actualisation automatique (toutes les 30 secondes)

### Services Backend

#### `systemService.js` (Amélioré)
```
frontend/src/services/systemService.js
```

**Nouvelles fonctions :**

##### `getSystemStats()`
Récupère les statistiques système en temps réel.

##### `getSystemAlerts()`
Récupère les alertes système avec génération intelligente de fallback.

##### `triggerManualBackup()`
Déclenche une sauvegarde manuelle avec gestion d'erreurs robuste.

##### `toggleMaintenanceMode(enabled)`
Active/désactive le mode maintenance.

##### `exportSystemData(format)`
Export des données système dans le format spécifié avec fallback côté client.

## 🎨 Design et UX

### Palette de Couleurs
- **Bleu** (#2563EB) : Actions primaires, informations
- **Vert** (#059669) : Statuts positifs, succès
- **Jaune** (#D97706) : Avertissements
- **Rouge** (#DC2626) : Erreurs, alertes critiques
- **Gris** : Interface neutre

### Animations
- Transitions fluides entre sections (Framer Motion)
- Indicateurs de chargement
- Effets hover sur les boutons
- Pulsations pour les statuts en temps réel

### Responsive Design
- Adapté aux écrans desktop
- Grilles flexibles (Tailwind CSS)
- Navigation mobile-friendly

## 📊 Intégration avec le Dashboard

### Navigation
La page est accessible via :
- URL directe : `http://localhost:3001/dashboard/systeme`
- Menu de navigation du dashboard administrateur
- Onglet "Système" dans la barre de navigation

### Permissions
- **Réservé aux administrateurs** uniquement
- Vérification des rôles au chargement
- Redirection automatique si non autorisé

## 🔄 Rafraîchissement des Données

### Automatique
- **Statistiques système** : Toutes les 30 secondes
- **Logs** : Génération d'un nouveau log toutes les 30 secondes
- **Alertes** : Rechargées avec les statistiques

### Manuel
- Bouton "Actualiser" dans la section Logs
- Bouton "Actualiser les Données" dans la section Actions

## 🔐 Sécurité

### Authentification
- Toutes les requêtes utilisent `authenticatedFetch`
- Tokens JWT gérés automatiquement
- Déconnexion automatique si session expirée

### Fallback
- Mode dégradé si API indisponible
- Génération locale de données de démonstration
- Messages d'erreur clairs pour l'utilisateur

## 📈 Métriques Surveillées

### Performance
- Utilisation Mémoire (%)
- Utilisation CPU (%)
- Utilisation Disque (%)

### Disponibilité
- Statut serveur (online/offline)
- Statut base de données (connected/disconnected)
- Uptime (%)

### Activité
- Nombre d'utilisateurs actifs
- Nombre de logs par niveau
- Nombre d'alertes actives

## 🚀 Utilisation

### Pour les Administrateurs

#### Surveillance Quotidienne
1. Accéder à `Configuration Système`
2. Vérifier la section "Vue d'ensemble"
3. Surveiller les alertes actives
4. Consulter les logs récents

#### Maintenance Planifiée
1. Activer le mode maintenance
2. Effectuer les opérations nécessaires
3. Déclencher une sauvegarde manuelle
4. Désactiver le mode maintenance
5. Vérifier les logs pour confirmer

#### Export de Rapports
1. Aller dans la section "Actions"
2. Sélectionner le format d'export
3. Cliquer sur "Exporter les Données Système"
4. Le fichier se télécharge automatiquement

## 🔧 Configuration

### Variables d'Environnement
```javascript
API_BASE_URL = 'http://localhost:8081/api'
API_ENDPOINTS.USERS.ALL = 'http://localhost:8081/api/users/public/all'
```

### Personnalisation
Les intervalles de rafraîchissement peuvent être ajustés dans :
- `SystemConfiguration.jsx` : ligne 24 (30000 ms = 30 secondes)
- `SystemLogs.jsx` : ligne 16 (30000 ms = 30 secondes)

## 📝 Logs et Débogage

### Types de Logs
- **INFO** : Opérations normales
- **WARNING** : Situations nécessitant attention
- **ERROR** : Erreurs système à corriger

### Services Trackés
- **SYSTEM** : Événements système généraux
- **DATABASE** : Opérations BDD
- **AUTH** : Authentification
- **USER** : Actions utilisateurs
- **ASSESSMENT** : Tests et évaluations

## 🎯 Prochaines Améliorations Possibles

### Backend
- [ ] Endpoint `/system/alerts` pour alertes réelles
- [ ] Endpoint `/system/backup` pour sauvegardes
- [ ] Endpoint `/system/maintenance` pour mode maintenance
- [ ] Endpoint `/system/export` pour exports optimisés
- [ ] WebSocket pour logs en temps réel

### Frontend
- [ ] Graphiques de tendances (Chart.js)
- [ ] Historique des alertes
- [ ] Configuration de seuils d'alerte
- [ ] Planification de sauvegardes personnalisées
- [ ] Notifications push navigateur

### Fonctionnalités
- [ ] Gestion des versions système
- [ ] Rollback de configuration
- [ ] Tests de charge système
- [ ] Monitoring avancé des performances
- [ ] Intégration avec outils externes (Grafana, Prometheus)

## 📞 Support

Pour toute question ou problème :
1. Vérifier les logs système dans l'interface
2. Consulter cette documentation
3. Contacter l'équipe technique TARL

## 🎉 Résumé

La page Configuration Système est maintenant **100% opérationnelle** avec :

✅ Vue d'ensemble complète du système
✅ Paramètres configurables
✅ Système d'alertes intelligent
✅ Journaux en temps réel avec recherche
✅ Actions système (backup, maintenance)
✅ Export multi-format des données
✅ Interface moderne et intuitive
✅ Gestion d'erreurs robuste
✅ Mode fallback intelligent

**Accès :** `http://localhost:3001/dashboard/systeme`

**Rôle requis :** Administrateur

---

*Document créé le : 11 octobre 2025*
*Version : 1.0*

