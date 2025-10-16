# 🚀 Guide Rapide - Configuration Système

## Accès Rapide

**URL :** `http://localhost:3001/dashboard/systeme`

**Rôle requis :** Administrateur

## ⚡ Démarrage en 3 Étapes

### 1. Connexion
```
1. Accédez à http://localhost:3001/login
2. Connectez-vous avec un compte administrateur
3. Vous serez redirigé vers le dashboard
```

### 2. Navigation
```
1. Dans la barre de navigation, cliquez sur "Système" ou "⚙️"
2. Vous accédez automatiquement à la page Configuration Système
```

### 3. Utilisation
```
Choisissez une section selon votre besoin :
- 📊 Vue d'ensemble : Statistiques système
- ⚙️ Paramètres : Configuration
- 🔔 Alertes : Surveillance
- 📋 Journaux : Logs en temps réel
- 🎯 Actions : Opérations système
```

## 🎯 Cas d'Usage Rapides

### Surveiller le Système
```
1. Cliquer sur "Vue d'ensemble"
2. Vérifier les indicateurs :
   - ✅ Serveur en ligne
   - ✅ Base de données connectée
   - ✅ Uptime > 99%
3. Surveiller l'utilisation des ressources
```

### Activer le Mode Maintenance
```
1. Aller dans "Paramètres"
2. Basculer "Mode Maintenance" sur ON
3. Confirmer l'activation
4. Effectuer vos opérations
5. Désactiver après maintenance
```

### Consulter les Logs
```
1. Cliquer sur "Journaux"
2. Utiliser les filtres :
   - Rechercher : Taper un mot-clé
   - Niveau : Sélectionner ERROR/WARNING/INFO
3. Logs mis à jour automatiquement toutes les 30s
```

### Sauvegarder Manuellement
```
1. Aller dans "Actions"
2. Cliquer sur "Sauvegarde Manuelle"
3. Attendre la confirmation
4. Vérifier dans "Vue d'ensemble" > Dernière sauvegarde
```

### Exporter les Données
```
1. Aller dans "Actions"
2. Sélectionner le format (JSON/CSV/XLSX/PDF)
3. Cliquer sur "Exporter les Données Système"
4. Le fichier se télécharge automatiquement
```

## 📊 Interface Visuelle

### Sections Disponibles

```
┌─────────────────────────────────────────────────────┐
│ ⚙️ Configuration Système                            │
│ Paramètres, alertes et journaux système            │
│ [📊 Vue d'ensemble] [⚙️ Paramètres] [🔔 Alertes]   │
│ [📋 Journaux] [🎯 Actions]                         │
└─────────────────────────────────────────────────────┘
```

### Vue d'ensemble

```
┌─────────────┬──────────────┬──────────────┬──────────────┐
│ 🖥️ Serveur  │ 💾 Base BDD  │ ⏱️ Uptime    │ 👥 Users     │
│ ✅ En ligne │ ✅ Connectée │ 99.9%        │ 15 actifs    │
└─────────────┴──────────────┴──────────────┴──────────────┘

┌──────────────────────────┐  ┌──────────────────────────┐
│ 📦 Informations Système  │  │ 📈 Utilisation Ressources│
│ Version : 1.2.0          │  │ Mémoire : [====    ] 65% │
│ Dernier backup : 10/10   │  │ CPU     : [===     ] 45% │
│ Stockage : 2.5 GB total  │  │ Disque  : [=====   ] 72% │
└──────────────────────────┘  └──────────────────────────┘
```

### Journaux

```
┌─────────────────────────────────────────────────────┐
│ 📋 Logs Système                                     │
│ [Rechercher...] [Tous les niveaux ▼] [🔄 Actualiser]│
├─────────────────────────────────────────────────────┤
│ ℹ️ SYSTEM | 10:30:15                                │
│   Plateforme TARL démarrée avec succès              │
│                                                      │
│ ⚠️ DATABASE | 10:25:42                              │
│   Utilisation mémoire élevée détectée               │
│                                                      │
│ ❌ ERROR | 10:20:11                                 │
│   Erreur de connexion temporaire                    │
└─────────────────────────────────────────────────────┘
│ Erreurs: 1  │ Avertissements: 3  │ Infos: 15       │
└─────────────────────────────────────────────────────┘
```

### Actions

```
┌──────────────────────┬──────────────────────┐
│ 💾 Sauvegarde        │ 🔧 Mode Maintenance  │
│ Créer backup         │ Activer/Désactiver   │
├──────────────────────┼──────────────────────┤
│ 🔄 Actualiser        │ 🔃 Redémarrer        │
│ Recharger données    │ Redémarrer interface │
└──────────────────────┴──────────────────────┘

┌─────────────────────────────────────────────┐
│ 📤 Export des Données                       │
│ Format : [JSON ▼]                           │
│ [📥 Exporter les Données Système]           │
│ [📊 Exporter Logs] [👥 Exporter Users]      │
└─────────────────────────────────────────────┘
```

## 🔔 Alertes et Notifications

### Types d'Alertes

```
🔴 CRITIQUE : Action immédiate requise
   - Serveur hors ligne
   - Base de données déconnectée
   - Espace disque critique

🟡 AVERTISSEMENT : À surveiller
   - Utilisation mémoire élevée
   - Logs d'erreurs fréquents
   - Performance dégradée

🔵 INFORMATION : Pour information
   - Sauvegarde réussie
   - Mise à jour disponible
   - Maintenance planifiée
```

## ⚙️ Paramètres Disponibles

### Mode Maintenance
- **Activé** : Désactive l'accès public, administrateurs uniquement
- **Désactivé** : Accès normal pour tous les utilisateurs

### Sauvegardes Automatiques
- **Activé** : Backup quotidien automatique à 2h du matin
- **Désactivé** : Sauvegardes manuelles uniquement

### Notifications Email
- **Activé** : Emails pour alertes critiques
- **Désactivé** : Pas de notifications email

### Logs Détaillés
- **Activé** : Débogage complet (peut ralentir le système)
- **Désactivé** : Logs standards uniquement

## 📈 Indicateurs à Surveiller

### 🟢 Système Sain
```
✅ Serveur en ligne
✅ BDD connectée
✅ Uptime > 99%
✅ CPU < 70%
✅ Mémoire < 80%
✅ Disque < 85%
✅ Aucune alerte critique
```

### 🟡 Attention Requise
```
⚠️ CPU > 70%
⚠️ Mémoire > 80%
⚠️ Disque > 85%
⚠️ Alertes avertissement actives
⚠️ Logs d'erreurs fréquents
```

### 🔴 Action Immédiate
```
❌ Serveur hors ligne
❌ BDD déconnectée
❌ Disque > 95%
❌ Alertes critiques actives
❌ Uptime < 95%
```

## 💡 Bonnes Pratiques

### Surveillance Quotidienne
1. ✅ Vérifier Vue d'ensemble chaque matin
2. ✅ Consulter les alertes actives
3. ✅ Parcourir les logs récents
4. ✅ Vérifier utilisation des ressources

### Maintenance Hebdomadaire
1. ✅ Déclencher une sauvegarde manuelle
2. ✅ Vérifier les logs ERROR/WARNING
3. ✅ Exporter les données pour archivage
4. ✅ Vérifier l'espace disque disponible

### Maintenance Mensuelle
1. ✅ Analyser les tendances d'utilisation
2. ✅ Nettoyer les anciens logs
3. ✅ Vérifier les performances système
4. ✅ Planifier les mises à jour

## 🆘 Résolution de Problèmes

### Le serveur apparaît hors ligne
```
1. Vérifier les services backend
2. Consulter les logs d'erreur
3. Redémarrer les services si nécessaire
4. Vérifier la connexion réseau
```

### Les logs ne se chargent pas
```
1. Actualiser la page
2. Vérifier la console navigateur (F12)
3. Vérifier l'API backend
4. Contacter le support technique
```

### L'export échoue
```
1. Vérifier la connexion internet
2. Essayer un autre format
3. Vérifier l'espace disque local
4. Utiliser le mode fallback (automatique)
```

### Mode maintenance ne s'active pas
```
1. Vérifier vos permissions admin
2. Actualiser la page
3. Consulter les logs système
4. Réessayer l'opération
```

## 📞 Raccourcis Clavier (À venir)

```
Ctrl + R : Actualiser les données
Ctrl + L : Aller aux Logs
Ctrl + E : Exporter les données
Ctrl + M : Basculer mode maintenance
```

## 🎯 Checklist Rapide

### Avant de quitter
- [ ] Vérifier qu'aucune alerte critique n'est active
- [ ] S'assurer que le serveur est en ligne
- [ ] Vérifier que la BDD est connectée
- [ ] Désactiver le mode maintenance si activé
- [ ] Consulter les derniers logs

### Après maintenance
- [ ] Déclencher une sauvegarde manuelle
- [ ] Vérifier tous les services
- [ ] Consulter les logs pour erreurs
- [ ] Tester les fonctionnalités critiques
- [ ] Informer l'équipe de la fin de maintenance

## 📚 Ressources

- **Documentation Complète** : `DOCUMENTATION_SYSTEME_CONFIGURATION.md`
- **Support Technique** : Consulter les logs système
- **API Backend** : `http://localhost:8081/api`

---

**Version :** 1.0  
**Date :** 11 octobre 2025  
**Statut :** ✅ Opérationnel

*Pour toute question, consultez la documentation complète ou contactez l'équipe technique TARL.*

