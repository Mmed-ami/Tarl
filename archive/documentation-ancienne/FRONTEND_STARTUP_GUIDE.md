# Guide de Démarrage du Frontend - Plateforme TARL

## Vue d'ensemble

Ce guide documente le processus de démarrage du frontend React pour la Plateforme Cloud d'Enseignement Adaptatif TARL.

## Prérequis

### Logiciels Requis
- **Node.js 18+** (version 18.x recommandée)
- **npm 9+** (version 10.9.2 utilisée)
- **Backend Spring Boot** (doit être en cours d'exécution sur le port 8080)

### Vérification des Prérequis

```bash
# Vérifier Node.js
node --version

# Vérifier npm
npm --version

# Vérifier que le backend est en cours d'exécution
curl http://localhost:8080/api/health
```

## Structure du Projet Frontend

```
frontend/
├── public/
│   ├── assets/
│   │   └── Lg.png
│   └── vite.svg
├── src/
│   ├── components/
│   │   ├── homepage/
│   │   ├── Navbar.jsx
│   │   └── ...
│   ├── contexts/
│   │   ├── AuthContext.jsx
│   │   └── ...
│   ├── pages/
│   │   ├── HomePage.jsx
│   │   ├── LoginPage.jsx
│   │   └── ...
│   ├── services/
│   │   ├── authService.js
│   │   └── ...
│   └── styles/
│       └── index.css
├── package.json
├── vite.config.js
└── tailwind.config.js
```

## Installation des Dépendances

### 1. Navigation vers le Répertoire Frontend

```bash
cd frontend
```

### 2. Installation des Dépendances

```bash
# Installer toutes les dépendances
npm install
```

**Dépendances principales :**
- **React 19** - Framework principal
- **React Router** - Navigation
- **Tailwind CSS** - Framework CSS
- **Axios** - Client HTTP
- **Vite** - Build tool

## Démarrage du Frontend

### 1. Démarrage en Mode Développement

```bash
# Démarrer le serveur de développement
npm run dev
```

**Résultat attendu :**
```
  VITE v5.0.0  ready in XXX ms

  ➜  Local:   http://localhost:3000/
  ➜  Network: use --host to expose
  ➜  press h to show help
```

### 2. Démarrage en Mode Production

```bash
# Construire l'application
npm run build

# Prévisualiser la version de production
npm run preview
```

## Vérification du Démarrage

### 1. Vérification du Port

```bash
# Vérifier que le port 3000 est en écoute
netstat -an | findstr :3000
```

**Résultat attendu :**
```
TCP    0.0.0.0:3000           0.0.0.0:0              LISTENING
```

### 2. Test de l'Interface Utilisateur

Ouvrir un navigateur et accéder à :
```
http://localhost:3000
```

**Pages disponibles :**
- **Page d'accueil** - `/`
- **Connexion** - `/login`
- **Inscription** - `/register`
- **Tableau de bord** - `/dashboard` (protégé)

## Configuration de l'Application

### Variables d'Environnement

Créer un fichier `.env` dans le répertoire `frontend/` :

```env
# URL de l'API backend
VITE_API_URL=http://localhost:8080

# Mode de développement
VITE_DEV_MODE=true

# URL de l'application
VITE_APP_URL=http://localhost:3000
```

### Configuration Vite

Le fichier `vite.config.js` configure :
- **Port de développement :** 3000
- **Proxy API :** Redirection vers le backend
- **Hot reload :** Activé
- **Build optimization :** Activée

## Fonctionnalités Principales

### 1. Authentification
- **Connexion** avec email/mot de passe
- **Inscription** avec validation
- **Gestion des tokens JWT**
- **Déconnexion**

### 2. Navigation
- **Navbar responsive** avec menu hamburger
- **Navigation basée sur les rôles**
- **Routes protégées**
- **Redirection automatique**

### 3. Interface Utilisateur
- **Design responsive** (mobile-first)
- **Thème sombre/clair**
- **Support multilingue** (Français, Anglais, Arabe)
- **Composants réutilisables**

### 4. Gestion d'État
- **Context API** pour l'authentification
- **Context API** pour les notifications
- **Context API** pour le thème
- **Hooks personnalisés**

## Scripts Disponibles

### Scripts de Développement

```bash
# Démarrer le serveur de développement
npm run dev

# Construire l'application
npm run build

# Prévisualiser la version de production
npm run preview

# Lancer les tests
npm run test

# Lancer les tests en mode watch
npm run test:watch
```

### Scripts de Linting

```bash
# Vérifier le code avec ESLint
npm run lint

# Corriger automatiquement les erreurs ESLint
npm run lint:fix
```

## Dépannage

### Problèmes Courants

#### 1. Erreur de Connexion au Backend
```bash
# Vérifier que le backend est en cours d'exécution
curl http://localhost:8080/api/health

# Vérifier la configuration de l'API URL
cat .env
```

#### 2. Port 3000 Déjà Utilisé
```bash
# Identifier le processus utilisant le port
netstat -ano | findstr :3000

# Arrêter le processus si nécessaire
taskkill /PID <PID> /F
```

#### 3. Erreur de Dépendances
```bash
# Supprimer node_modules et package-lock.json
rm -rf node_modules package-lock.json

# Réinstaller les dépendances
npm install
```

#### 4. Erreur de Build
```bash
# Nettoyer le cache
npm run clean

# Réinstaller les dépendances
npm install

# Reconstruire
npm run build
```

### Logs de Débogage

#### Mode Développement
- **Console du navigateur** - Erreurs JavaScript
- **Onglet Network** - Requêtes API
- **Onglet React DevTools** - État des composants

#### Mode Production
- **Logs serveur** - Erreurs de build
- **Console du navigateur** - Erreurs runtime

## Optimisation des Performances

### 1. Code Splitting
- **Lazy loading** des pages
- **Chunk splitting** automatique
- **Preloading** des routes importantes

### 2. Optimisation des Images
- **Compression automatique**
- **Formats modernes** (WebP)
- **Lazy loading** des images

### 3. Caching
- **Cache des assets** statiques
- **Cache des requêtes API**
- **Service Worker** (optionnel)

## Tests

### Tests Unitaires
```bash
# Lancer tous les tests
npm test

# Lancer les tests en mode watch
npm run test:watch

# Générer un rapport de couverture
npm run test:coverage
```

### Tests d'Intégration
- **Tests des composants** avec React Testing Library
- **Tests des services** API
- **Tests des hooks** personnalisés

## Déploiement

### Build de Production
```bash
# Construire l'application optimisée
npm run build

# Prévisualiser la version de production
npm run preview
```

### Déploiement sur Serveur
```bash
# Copier les fichiers de build
cp -r dist/* /var/www/html/

# Configurer le serveur web (nginx/apache)
# Rediriger toutes les routes vers index.html
```

## Sécurité

### Bonnes Pratiques
- **Validation des entrées** côté client
- **Sanitisation des données**
- **Protection XSS** avec React
- **HTTPS** en production

### Configuration CORS
- **Origines autorisées** configurées
- **Méthodes HTTP** limitées
- **Headers** sécurisés

## Monitoring

### Métriques de Performance
- **Core Web Vitals**
- **Temps de chargement**
- **Taille du bundle**
- **Erreurs JavaScript**

### Outils de Monitoring
- **Lighthouse** - Audit de performance
- **WebPageTest** - Tests de vitesse
- **Sentry** - Monitoring d'erreurs

## Support

Pour toute question ou problème :
1. Vérifier la console du navigateur
2. Consulter la documentation React/Vite
3. Vérifier les logs de développement
4. Contacter l'équipe de développement

---

**Dernière mise à jour :** 15 août 2025
**Version :** 1.0

