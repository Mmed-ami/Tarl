# Index - Durées Réelles des Tests TARL

## 📚 Guide de Navigation

Ce document vous aide à trouver rapidement le fichier dont vous avez besoin.

---

## 🚀 Démarrage Rapide

### Je veux appliquer les modifications maintenant !
👉 **[GUIDE_INSTALLATION_DUREES_REELLES.md](GUIDE_INSTALLATION_DUREES_REELLES.md)**

### Je veux comprendre les changements
👉 **[README_DUREES_REELLES.md](README_DUREES_REELLES.md)**

### Je veux voir à quoi ça ressemble
👉 **[APERCU_INTERFACE_TESTS.md](APERCU_INTERFACE_TESTS.md)**

### Je veux vérifier que tout est OK
👉 Exécuter : `psql -U postgres -d tarl_assessments -f VERIFICATION_RAPIDE.sql`

---

## 📂 Tous les Fichiers

### 1. 📖 Documentation

| Fichier | Description | Utilisation |
|---------|-------------|-------------|
| **[README_DUREES_REELLES.md](README_DUREES_REELLES.md)** | Documentation complète des nouvelles durées | Lire en premier pour comprendre |
| **[GUIDE_INSTALLATION_DUREES_REELLES.md](GUIDE_INSTALLATION_DUREES_REELLES.md)** | Guide pas à pas d'installation | Suivre pour appliquer les modifications |
| **[APERCU_INTERFACE_TESTS.md](APERCU_INTERFACE_TESTS.md)** | Aperçu visuel de l'interface | Voir le rendu final |
| **[RECAPITULATIF_MODIFICATIONS.md](RECAPITULATIF_MODIFICATIONS.md)** | Résumé complet des modifications | Vue d'ensemble technique |
| **[INDEX_DUREES_REELLES.md](INDEX_DUREES_REELLES.md)** | Ce fichier - Index de navigation | Trouver rapidement un fichier |

### 2. 🔧 Scripts SQL

| Fichier | Description | Commande |
|---------|-------------|----------|
| **[UPDATE_DUREES_REELLES_TESTS.sql](UPDATE_DUREES_REELLES_TESTS.sql)** | Script de mise à jour principal | `psql -U postgres -d tarl_assessments -f UPDATE_DUREES_REELLES_TESTS.sql` |
| **[insert_ce6_tests_fixed.sql](insert_ce6_tests_fixed.sql)** | Script d'insertion modifié | `psql -U postgres -d tarl_assessments -f insert_ce6_tests_fixed.sql` |
| **[VERIFICATION_RAPIDE.sql](VERIFICATION_RAPIDE.sql)** | Vérification complète | `psql -U postgres -d tarl_assessments -f VERIFICATION_RAPIDE.sql` |
| **[VERIFIER_DUREES_ACTUELLES.sql](VERIFIER_DUREES_ACTUELLES.sql)** | Vérification simple | `psql -U postgres -d tarl_assessments -f VERIFIER_DUREES_ACTUELLES.sql` |

---

## 🎯 Par Objectif

### 🔍 Je veux comprendre les changements

1. **[README_DUREES_REELLES.md](README_DUREES_REELLES.md)** - Vue d'ensemble complète
   - Tableau récapitulatif des durées
   - Justification par niveau
   - Impact sur l'architecture

2. **[APERCU_INTERFACE_TESTS.md](APERCU_INTERFACE_TESTS.md)** - Visualisation
   - Maquettes ASCII pour chaque niveau
   - Comparaison avant/après
   - Exemples concrets

3. **[RECAPITULATIF_MODIFICATIONS.md](RECAPITULATIF_MODIFICATIONS.md)** - Détails techniques
   - Liste des fichiers modifiés
   - Statistiques complètes
   - Impact sur l'architecture

### 🚀 Je veux installer/mettre à jour

1. **[GUIDE_INSTALLATION_DUREES_REELLES.md](GUIDE_INSTALLATION_DUREES_REELLES.md)** - Guide principal
   - 3 méthodes d'installation
   - Commandes complètes
   - Dépannage

2. **[UPDATE_DUREES_REELLES_TESTS.sql](UPDATE_DUREES_REELLES_TESTS.sql)** - Mise à jour BDD existante
   ```bash
   psql -U postgres -d tarl_assessments -f UPDATE_DUREES_REELLES_TESTS.sql
   ```

3. **[insert_ce6_tests_fixed.sql](insert_ce6_tests_fixed.sql)** - Nouvelle installation
   ```bash
   psql -U postgres -d tarl_assessments -f insert_ce6_tests_fixed.sql
   ```

### ✅ Je veux vérifier que tout fonctionne

1. **[VERIFICATION_RAPIDE.sql](VERIFICATION_RAPIDE.sql)** - Vérification complète
   ```bash
   psql -U postgres -d tarl_assessments -f VERIFICATION_RAPIDE.sql
   ```
   - Durées par niveau
   - Objectifs et questions
   - Tests problématiques
   - Résumé final

2. **[VERIFIER_DUREES_ACTUELLES.sql](VERIFIER_DUREES_ACTUELLES.sql)** - Vérification simple
   ```bash
   psql -U postgres -d tarl_assessments -f VERIFIER_DUREES_ACTUELLES.sql
   ```

### 🐛 J'ai un problème

1. **[GUIDE_INSTALLATION_DUREES_REELLES.md](GUIDE_INSTALLATION_DUREES_REELLES.md)** - Section Dépannage
   - Solutions aux problèmes courants
   - Commandes de diagnostic
   - Procédures de rollback

2. **[VERIFICATION_RAPIDE.sql](VERIFICATION_RAPIDE.sql)** - Diagnostic
   - Identifie les problèmes
   - Actions recommandées

---

## 📊 Tableau Récapitulatif des Durées

| Niveau | Questions | Durée | Temps/Question | Fichier Concerné |
|--------|-----------|-------|----------------|------------------|
| **CE1** | 30 | 45 min | 1min30 | Tous |
| **CE2** | 30 | 50 min | 1min40 | Tous |
| **CE3** | 30 | 55 min | 1min50 | Tous |
| **CE4** | 30 | 60 min | 2min00 | Tous |
| **CE5** | 30 | 65 min | 2min10 | Tous |
| **CE6** | 30 | 70 min | 2min20 | Tous |

---

## 🔗 Liens Rapides

### Documentation Principale
- [README_DUREES_REELLES.md](README_DUREES_REELLES.md) - Documentation complète
- [GUIDE_INSTALLATION_DUREES_REELLES.md](GUIDE_INSTALLATION_DUREES_REELLES.md) - Guide d'installation
- [APERCU_INTERFACE_TESTS.md](APERCU_INTERFACE_TESTS.md) - Aperçu interface

### Scripts SQL
- [UPDATE_DUREES_REELLES_TESTS.sql](UPDATE_DUREES_REELLES_TESTS.sql) - Mise à jour
- [VERIFICATION_RAPIDE.sql](VERIFICATION_RAPIDE.sql) - Vérification

### Technique
- [RECAPITULATIF_MODIFICATIONS.md](RECAPITULATIF_MODIFICATIONS.md) - Détails techniques
- [insert_ce6_tests_fixed.sql](insert_ce6_tests_fixed.sql) - Insertion modifiée

---

## 📖 Ordre de Lecture Recommandé

### Pour un débutant
1. **[README_DUREES_REELLES.md](README_DUREES_REELLES.md)** - Comprendre les changements
2. **[APERCU_INTERFACE_TESTS.md](APERCU_INTERFACE_TESTS.md)** - Visualiser le résultat
3. **[GUIDE_INSTALLATION_DUREES_REELLES.md](GUIDE_INSTALLATION_DUREES_REELLES.md)** - Appliquer les modifications

### Pour un développeur
1. **[RECAPITULATIF_MODIFICATIONS.md](RECAPITULATIF_MODIFICATIONS.md)** - Vue technique
2. **[UPDATE_DUREES_REELLES_TESTS.sql](UPDATE_DUREES_REELLES_TESTS.sql)** - Examiner le script
3. **[GUIDE_INSTALLATION_DUREES_REELLES.md](GUIDE_INSTALLATION_DUREES_REELLES.md)** - Déploiement

### Pour un administrateur système
1. **[GUIDE_INSTALLATION_DUREES_REELLES.md](GUIDE_INSTALLATION_DUREES_REELLES.md)** - Installation
2. **[VERIFICATION_RAPIDE.sql](VERIFICATION_RAPIDE.sql)** - Vérification
3. **[README_DUREES_REELLES.md](README_DUREES_REELLES.md)** - Référence

---

## 🔍 Recherche par Mot-Clé

### Durées
- **[README_DUREES_REELLES.md](README_DUREES_REELLES.md)** - Justification des durées
- **[UPDATE_DUREES_REELLES_TESTS.sql](UPDATE_DUREES_REELLES_TESTS.sql)** - Mise à jour des durées

### Installation
- **[GUIDE_INSTALLATION_DUREES_REELLES.md](GUIDE_INSTALLATION_DUREES_REELLES.md)** - Guide complet
- **[UPDATE_DUREES_REELLES_TESTS.sql](UPDATE_DUREES_REELLES_TESTS.sql)** - Script principal

### Vérification
- **[VERIFICATION_RAPIDE.sql](VERIFICATION_RAPIDE.sql)** - Diagnostic complet
- **[VERIFIER_DUREES_ACTUELLES.sql](VERIFIER_DUREES_ACTUELLES.sql)** - Vérification simple

### Interface
- **[APERCU_INTERFACE_TESTS.md](APERCU_INTERFACE_TESTS.md)** - Maquettes visuelles

### Technique
- **[RECAPITULATIF_MODIFICATIONS.md](RECAPITULATIF_MODIFICATIONS.md)** - Détails techniques
- **[insert_ce6_tests_fixed.sql](insert_ce6_tests_fixed.sql)** - Code SQL modifié

### Dépannage
- **[GUIDE_INSTALLATION_DUREES_REELLES.md](GUIDE_INSTALLATION_DUREES_REELLES.md)** - Section Dépannage

---

## 📱 Code Source Concerné

### Frontend
- **`frontend/src/pages/StudentTestSelectionPage.jsx`** - Page de sélection
  - Lignes 153-154 : Chargement des durées
  - Lignes 139-197 : Configuration des matières

- **`frontend/src/services/unifiedTestService.js`** - Service API
  - Lignes 21-40 : Récupération des tests par niveau/matière

### Backend
- **`backend/assessment-service/src/main/java/com/tarl/assessmentservice/entity/PlacementTest.java`**
  - Champ `durationMinutes` (ligne 45-46)

### Base de Données
- **Table** : `placement_tests`
- **Champs modifiés** : `duration_minutes`, `updated_at`
- **Enregistrements** : 18 (6 niveaux × 3 matières)

---

## 🎯 Cas d'Usage Fréquents

### "Je veux juste appliquer les modifications rapidement"
```bash
# 1. Lire le guide (5 min)
cat database/GUIDE_INSTALLATION_DUREES_REELLES.md

# 2. Appliquer les modifications (1 min)
psql -U postgres -d tarl_assessments -f database/UPDATE_DUREES_REELLES_TESTS.sql

# 3. Vérifier (1 min)
psql -U postgres -d tarl_assessments -f database/VERIFICATION_RAPIDE.sql
```

### "Je veux comprendre en détail avant d'appliquer"
1. Lire **[README_DUREES_REELLES.md](README_DUREES_REELLES.md)** (10 min)
2. Consulter **[APERCU_INTERFACE_TESTS.md](APERCU_INTERFACE_TESTS.md)** (5 min)
3. Examiner **[RECAPITULATIF_MODIFICATIONS.md](RECAPITULATIF_MODIFICATIONS.md)** (5 min)
4. Suivre **[GUIDE_INSTALLATION_DUREES_REELLES.md](GUIDE_INSTALLATION_DUREES_REELLES.md)** (5 min)

### "J'ai appliqué les modifications, je veux vérifier"
```bash
psql -U postgres -d tarl_assessments -f database/VERIFICATION_RAPIDE.sql
```

### "Quelque chose ne fonctionne pas"
1. Consulter la section **Dépannage** dans **[GUIDE_INSTALLATION_DUREES_REELLES.md](GUIDE_INSTALLATION_DUREES_REELLES.md)**
2. Exécuter **[VERIFICATION_RAPIDE.sql](VERIFICATION_RAPIDE.sql)** pour identifier le problème

---

## 📞 Besoin d'Aide ?

1. **Documentation** : Consultez les fichiers MD ci-dessus
2. **Vérification** : Exécutez `VERIFICATION_RAPIDE.sql`
3. **Dépannage** : Section dans le guide d'installation
4. **Logs** : 
   - Backend : `backend/assessment-service/logs/`
   - PostgreSQL : `/var/log/postgresql/`

---

## ✅ Checklist Complète

### Avant de Commencer
- [ ] Lire **[README_DUREES_REELLES.md](README_DUREES_REELLES.md)**
- [ ] Consulter **[APERCU_INTERFACE_TESTS.md](APERCU_INTERFACE_TESTS.md)**
- [ ] Backup de la base de données effectué

### Installation
- [ ] Suivre **[GUIDE_INSTALLATION_DUREES_REELLES.md](GUIDE_INSTALLATION_DUREES_REELLES.md)**
- [ ] Exécuter **[UPDATE_DUREES_REELLES_TESTS.sql](UPDATE_DUREES_REELLES_TESTS.sql)**
- [ ] Aucune erreur SQL

### Vérification
- [ ] Exécuter **[VERIFICATION_RAPIDE.sql](VERIFICATION_RAPIDE.sql)**
- [ ] 18 tests mis à jour
- [ ] Durées correctes affichées
- [ ] Interface testée

### Post-Installation
- [ ] Backend redémarré (si nécessaire)
- [ ] Cache navigateur vidé
- [ ] Tests fonctionnels réussis
- [ ] Documentation consultée

---

## 📅 Mise à Jour

**Date** : 17 Octobre 2025  
**Version** : 2.0  
**Statut** : ✅ Complet et testé

---

## 🌟 Résumé

Tous les fichiers nécessaires pour comprendre, appliquer et vérifier les nouvelles durées réelles des tests TARL sont disponibles et documentés. Utilisez cet index pour naviguer facilement entre les différentes ressources.

**Bon déploiement !** 🚀

---

**Auteur** : Plateforme TARL  
**Licence** : Usage interne  
**Contact** : Voir documentation principale

