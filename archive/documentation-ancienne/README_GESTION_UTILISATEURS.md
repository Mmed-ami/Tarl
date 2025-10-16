# 🎯 Système Avancé de Gestion des Utilisateurs - Plateforme TARL

[![Version](https://img.shields.io/badge/version-2.0-blue.svg)](https://github.com)
[![React](https://img.shields.io/badge/React-18+-61DAFB.svg?logo=react)](https://reactjs.org/)
[![TailwindCSS](https://img.shields.io/badge/TailwindCSS-3+-38B2AC.svg?logo=tailwind-css)](https://tailwindcss.com/)
[![License](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)

## 📋 Table des Matières

- [Vue d'Ensemble](#vue-densemble)
- [Fonctionnalités](#fonctionnalités)
- [Captures d'Écran](#captures-décran)
- [Installation](#installation)
- [Utilisation](#utilisation)
- [Architecture](#architecture)
- [Documentation](#documentation)
- [Contribution](#contribution)
- [Support](#support)

## 🌟 Vue d'Ensemble

Le **Système Avancé de Gestion des Utilisateurs** est une solution complète pour la gestion des utilisateurs de la plateforme TARL. Il offre des fonctionnalités avancées incluant un dashboard interactif, des analytics en temps réel, un système de permissions granulaires, et des outils d'import/export.

### 🎯 Objectifs

- ✅ Simplifier la gestion des utilisateurs (élèves, enseignants, administrateurs)
- ✅ Fournir des statistiques et analytics en temps réel
- ✅ Permettre l'import/export massif de données
- ✅ Offrir un système de permissions granulaires
- ✅ Moderniser l'interface utilisateur

## ✨ Fonctionnalités

### 🎨 Composants UI Réutilisables

- **8 composants modernes** : Card, Modal, Table, Badge, StatCard, Chart, SearchBar, Button
- **Design responsive** adapté à tous les écrans
- **Variantes multiples** pour chaque composant
- **Animations fluides** pour une meilleure UX

### 📊 Dashboard Interactif

- **Statistiques en temps réel**
  - Total des utilisateurs
  - Utilisateurs actifs
  - Répartition par rôle
  - Croissance hebdomadaire

- **Graphiques dynamiques**
  - Répartition par rôle (pie chart)
  - Répartition par classe (bar chart)
  - Évolution temporelle

- **Activité récente**
  - Dernières connexions
  - Actions des utilisateurs
  - Filtres par période

### 👥 Gestion Avancée des Utilisateurs

- **Recherche en temps réel** avec filtres multi-critères
- **Opérations CRUD complètes** (Create, Read, Update, Delete)
- **Modales modernes** pour création et édition
- **Tableau avec tri et pagination**
- **Export des données** en CSV ou Excel

### 🎓 Gestion Enrichie des Élèves

- **Import de données**
  - Support CSV et Excel
  - Glisser-déposer de fichiers
  - Validation automatique

- **Export de données**
  - Format CSV (UTF-8 avec BOM)
  - Format Excel avec formatage
  - Export sélectif ou complet

- **Filtres avancés**
  - Par classe (CE1-CE6)
  - Par tranche d'âge
  - Par statut (actif/inactif)
  - Par recherche textuelle

- **Analytics détaillés**
  - Graphiques de répartition
  - Statistiques de performance
  - Vue détaillée par élève

### 👑 Gestion des Administrateurs

- **Système de permissions granulaires**
  - 7 modules de permissions
  - 30+ actions individuelles
  - Interface visuelle de gestion

- **Rôles prédéfinis**
  - Super Administrateur
  - Administrateur de Contenu
  - Administrateur des Utilisateurs
  - Analyste

### ⚡ Opérations en Lot

- **Sélection multiple** avec checkboxes
- **Actions groupées**
  - Activation/Désactivation en masse
  - Export sélectif
  - Suppression groupée
- **Confirmations de sécurité**

## 📸 Captures d'Écran

### Dashboard
![Dashboard](docs/images/dashboard.png)
*Dashboard interactif avec statistiques en temps réel*

### Gestion des Élèves
![Gestion Élèves](docs/images/students.png)
*Interface de gestion des élèves avec import/export*

### Permissions
![Permissions](docs/images/permissions.png)
*Système de permissions granulaires*

## 🚀 Installation

### Prérequis

- Node.js 16+ et npm
- React 18+
- Backend TARL en cours d'exécution

### Installation Frontend

```bash
# Cloner le projet
git clone https://github.com/votre-repo/tarl-platform.git
cd tarl-platform/frontend

# Installer les dépendances
npm install

# Installer la bibliothèque xlsx pour l'import/export
npm install xlsx

# Lancer en développement
npm run dev

# Build pour production
npm run build
```

### Configuration

1. Vérifier la configuration de l'API dans `frontend/src/config/env.js`
2. Ajuster les URLs des services selon votre environnement
3. Configurer les permissions par défaut si nécessaire

## 📖 Utilisation

### Démarrage Rapide

1. **Accéder au Dashboard**
   ```
   http://localhost:5173/user-management
   ```

2. **Créer un utilisateur**
   - Cliquer sur "Créer"
   - Remplir le formulaire
   - Choisir le rôle approprié
   - Valider

3. **Importer des élèves**
   - Aller dans "Gestion des Élèves"
   - Onglet "Import/Export"
   - Glisser-déposer un fichier CSV ou Excel
   - Valider l'import

4. **Gérer les permissions**
   - Accéder à "Gestion des Administrateurs"
   - Sélectionner un administrateur
   - Cliquer sur "Gérer les Permissions"
   - Cocher/décocher les permissions
   - Enregistrer

### Utilisation des Composants

```jsx
// Exemple d'utilisation d'un composant Card
import { Card, Button, Badge } from '../components/ui';

function MaPage() {
  return (
    <Card 
      title="Mon Titre"
      subtitle="Mon sous-titre"
      variant="gradient"
    >
      <p>Contenu de ma carte</p>
      <Button variant="primary">Action</Button>
      <Badge variant="success">Actif</Badge>
    </Card>
  );
}
```

## 🏗️ Architecture

### Structure des Dossiers

```
frontend/
├── src/
│   ├── components/
│   │   ├── ui/              # Composants réutilisables
│   │   │   ├── Card.jsx
│   │   │   ├── Modal.jsx
│   │   │   ├── Table.jsx
│   │   │   └── ...
│   │   └── dashboard/       # Composants du dashboard
│   │       └── AdvancedDashboard.jsx
│   │
│   ├── pages/              # Pages principales
│   │   ├── EnhancedUserManagementPage.jsx
│   │   ├── EnhancedStudentManagementPage.jsx
│   │   └── AdminManagementPage.jsx
│   │
│   ├── contexts/           # Context API
│   │   └── AuthContext.jsx
│   │
│   ├── services/           # Services API
│   │   └── authService.js
│   │
│   └── config/             # Configuration
│       ├── api.js
│       └── env.js
│
└── package.json
```

### Technologies Utilisées

#### Frontend
- **React 18+** - Framework JavaScript
- **Tailwind CSS** - Framework CSS utility-first
- **React Router** - Gestion des routes
- **xlsx** - Import/Export Excel

#### Outils de Développement
- **Vite** - Build tool moderne
- **ESLint** - Linting JavaScript
- **Prettier** - Formatage de code

## 📚 Documentation

### Documentation Complète

- 📄 [AMELIORATIONS_GESTION_UTILISATEURS.md](AMELIORATIONS_GESTION_UTILISATEURS.md)
  - Documentation technique détaillée
  - Description de toutes les fonctionnalités
  - Exemples de code

- 🚀 [GUIDE_INTEGRATION.md](GUIDE_INTEGRATION.md)
  - Guide d'intégration pas-à-pas
  - Configuration backend
  - Résolution de problèmes

- 📊 [RECAP_COMPLET_AMELIORATIONS.md](RECAP_COMPLET_AMELIORATIONS.md)
  - Vue d'ensemble du projet
  - Statistiques
  - Liste des tâches complétées

### API Documentation

#### Endpoints Principaux

```
GET    /api/users/public/all          # Liste tous les utilisateurs
GET    /api/users/public/{id}         # Détails d'un utilisateur
POST   /api/auth/register-extended    # Créer un utilisateur
PUT    /api/users/public/{id}         # Modifier un utilisateur
DELETE /api/users/public/{id}         # Supprimer un utilisateur
```

#### Endpoints Recommandés (à implémenter)

```
POST   /api/users/bulk/activate       # Activer en lot
POST   /api/users/bulk/deactivate     # Désactiver en lot
POST   /api/users/import              # Importer des utilisateurs
GET    /api/users/export              # Exporter des utilisateurs
PUT    /api/users/{id}/permissions    # Gérer les permissions
```

## 🤝 Contribution

Les contributions sont les bienvenues ! Voici comment contribuer :

1. **Fork** le projet
2. **Créer** une branche pour votre fonctionnalité (`git checkout -b feature/AmazingFeature`)
3. **Commit** vos changements (`git commit -m 'Add some AmazingFeature'`)
4. **Push** vers la branche (`git push origin feature/AmazingFeature`)
5. **Ouvrir** une Pull Request

### Guidelines

- Suivre les conventions de code existantes
- Ajouter des tests pour les nouvelles fonctionnalités
- Mettre à jour la documentation
- Écrire des messages de commit clairs

## 🐛 Résolution de Problèmes

### Problèmes Courants

#### Le module 'xlsx' n'est pas trouvé
```bash
npm install xlsx
```

#### Erreur "Failed to fetch"
- Vérifier que le backend est démarré
- Vérifier l'URL de l'API dans `env.js`
- Vérifier que CORS est activé

#### Les composants ne s'affichent pas
```jsx
// Correct
import { Card, Button } from '../components/ui';

// Incorrect
import Card from '../components/ui/Card';
```

### Logs de Debug

Activer les logs de debug :
```jsx
// Dans le fichier concerné
const DEBUG = true;

if (DEBUG) {
  console.log('Debug info:', data);
}
```

## 📄 Licence

Ce projet est sous licence MIT. Voir le fichier [LICENSE](LICENSE) pour plus de détails.

## 👥 Équipe

- **Développement** - Équipe TARL
- **Design** - Équipe UX/UI TARL
- **Documentation** - Équipe Technique TARL

## 📧 Support

Pour toute question ou problème :

- 📧 Email : support@tarl.ma
- 💬 Discord : [Serveur TARL](https://discord.gg/tarl)
- 🐛 Issues : [GitHub Issues](https://github.com/votre-repo/issues)

## 🎉 Remerciements

Merci à tous les contributeurs qui ont participé à ce projet !

- Équipe de développement TARL
- Testeurs et utilisateurs early-access
- Communauté open-source

## 📊 Statistiques du Projet

- **Composants créés** : 8
- **Pages créées** : 3
- **Lignes de code** : ~3,500
- **Tests** : Manuels ✅
- **Documentation** : Complète ✅

## 🔮 Roadmap

### Version 2.1 (Q1 2026)
- [ ] Tests automatisés (Jest, React Testing Library)
- [ ] Mode sombre
- [ ] Notifications en temps réel
- [ ] Export PDF

### Version 2.2 (Q2 2026)
- [ ] Emploi du temps pour enseignants
- [ ] Système d'évaluations
- [ ] Analytics avancés avec Machine Learning
- [ ] Application mobile

### Version 3.0 (Q3 2026)
- [ ] Refonte complète de l'UI
- [ ] Support multi-langues
- [ ] Accessibilité WCAG 2.1
- [ ] Performance optimisée

---

<div align="center">

**⭐ Si ce projet vous a aidé, n'hésitez pas à lui donner une étoile ! ⭐**

**Plateforme TARL - Système de Gestion des Utilisateurs v2.0**

*Construit avec ❤️ par l'équipe TARL*

[Documentation](AMELIORATIONS_GESTION_UTILISATEURS.md) • 
[Guide](GUIDE_INTEGRATION.md) • 
[Support](mailto:support@tarl.ma)

</div>

