# 🚀 Guide d'Installation - Phase 2 

## 📋 Vue d'Ensemble

Ce guide vous accompagne pas-à-pas dans l'installation et la configuration de la **Phase 2** des améliorations TARL.

**Durée estimée** : 30-60 minutes  
**Niveau** : Intermédiaire  
**Prérequis** : Avoir complété la Phase 1 (composants UI de base)

---

## ✅ Checklist Avant Installation

- [ ] Node.js 16+ installé
- [ ] npm ou yarn configuré
- [ ] Backend TARL fonctionnel
- [ ] Base de données PostgreSQL accessible
- [ ] Droits d'administration sur la base de données

---

## 📦 ÉTAPE 1 : Installation des Dépendances

### Frontend

```bash
cd frontend

# Installer xlsx (déjà fait normalement)
npm install xlsx

# Vérifier l'installation
npm list xlsx
```

### Backend

Aucune dépendance supplémentaire nécessaire (tout est en Spring Boot natif).

---

## 🗄️ ÉTAPE 2 : Configuration de la Base de Données

### Créer la table audit_logs

```bash
# Se connecter à PostgreSQL
psql -U postgres -d tarl_users

# Exécuter le script SQL
\i database/audit-logs-schema.sql

# Vérifier la création
\dt audit_logs

# Quitter
\q
```

### Vérification

```sql
-- Vérifier la structure
SELECT column_name, data_type 
FROM information_schema.columns 
WHERE table_name = 'audit_logs';

-- Vérifier les index
SELECT indexname, indexdef 
FROM pg_indexes 
WHERE tablename = 'audit_logs';
```

---

## 🔧 ÉTAPE 3 : Configuration Backend

### A. Activer les endpoints d'audit

Les fichiers suivants ont été créés :
- `backend/auth-service/.../entity/AuditLog.java`
- `backend/auth-service/.../repository/AuditLogRepository.java`
- `backend/auth-service/.../controller/AuditLogController.java`
- `backend/auth-service/.../service/AuditLogService.java`

### B. Recompiler le backend

```bash
cd backend/auth-service

# Maven
mvn clean install

# Ou avec Docker
docker-compose build auth-service
```

### C. Redémarrer les services

```bash
# Si vous utilisez Docker
docker-compose restart auth-service

# Ou redémarrer manuellement
```

### D. Vérifier les endpoints

```bash
# Test de l'endpoint de création
curl -X POST http://localhost:8081/api/audit-logs \
  -H "Content-Type: application/json" \
  -d '{
    "action": "TEST",
    "entityType": "USER",
    "userEmail": "test@tarl.ma",
    "details": "{\"message\": \"Test de log\"}"
  }'

# Test de récupération
curl http://localhost:8081/api/audit-logs
```

---

## 🎨 ÉTAPE 4 : Configuration Frontend

### A. Mettre à jour App.jsx

#### Option 1 : Remplacement complet

```bash
# Sauvegarder l'ancien App.jsx
cp frontend/src/App.jsx frontend/src/App-old.jsx

# Utiliser le nouveau avec lazy loading
cp frontend/src/App-with-lazy-loading.jsx frontend/src/App.jsx
```

#### Option 2 : Intégration manuelle

Ajouter dans votre `App.jsx` existant :

```jsx
import { lazy, Suspense } from 'react';
import { lazyWithRetry } from './utils/lazyLoad';
import LoadingFallback from './components/LoadingFallback';

// Lazy load des pages lourdes
const EnhancedUserManagementPage = lazyWithRetry(
  () => import('./pages/EnhancedUserManagementPage')
);

// Dans vos routes
<Suspense fallback={<LoadingFallback type="page" />}>
  <Route path="/user-management" element={<EnhancedUserManagementPage />} />
</Suspense>
```

### B. Ajouter la route des Audit Logs

```jsx
import AuditLogsPage from './pages/AuditLogsPage';

// Dans vos routes
<Route 
  path="/audit-logs" 
  element={
    <ProtectedRoute requiredRole="admin">
      <AuditLogsPage />
    </ProtectedRoute>
  } 
/>
```

### C. Mettre à jour la navigation

Dans votre `Navbar.jsx` ou composant de navigation :

```jsx
const adminMenuItems = [
  // ... items existants
  {
    name: 'Logs d\'Audit',
    path: '/audit-logs',
    icon: '📋',
    roles: ['admin']
  }
];
```

---

## 🧪 ÉTAPE 5 : Tests

### A. Test de la Pagination

```bash
# Lancer le frontend
cd frontend
npm run dev

# Accéder à http://localhost:5173/enhanced-student-management
# Vérifier que la pagination fonctionne
```

### B. Test du Lazy Loading

```bash
# Ouvrir les DevTools (F12)
# Onglet Network
# Charger une page
# Vérifier que les chunks sont chargés à la demande
```

### C. Test des Audit Logs

```bash
# 1. Créer un élève
# 2. Vérifier dans les DevTools Network qu'un POST vers /api/audit-logs est fait
# 3. Aller sur /audit-logs
# 4. Vérifier que le log apparaît
```

### D. Test de la Validation Import

```bash
# 1. Créer un fichier Excel de test avec des erreurs
# 2. Importer le fichier
# 3. Vérifier que le modal de validation s'affiche
# 4. Vérifier que les erreurs sont listées
# 5. Corriger et ré-importer
```

### E. Test de l'Accessibilité

```bash
# 1. Naviguer avec Tab
# 2. Utiliser Enter pour valider
# 3. Utiliser Escape pour fermer les modals
# 4. Utiliser les flèches dans les listes
# 5. Vérifier avec un lecteur d'écran (NVDA, JAWS)
```

---

## 📊 ÉTAPE 6 : Vérification

### Checklist de Validation

#### Frontend
- [ ] Les pages se chargent avec skeleton loaders
- [ ] La pagination affiche le bon nombre d'éléments
- [ ] Les logs d'audit s'enregistrent localement
- [ ] L'import affiche le modal de validation
- [ ] La navigation au clavier fonctionne
- [ ] Les ARIA labels sont présents

#### Backend
- [ ] La table audit_logs existe
- [ ] Les endpoints répondent correctement
- [ ] Les logs sont sauvegardés en base
- [ ] Les index sont créés
- [ ] Les requêtes sont rapides

#### Performance
- [ ] Bundle size réduit (vérifier avec `npm run build`)
- [ ] Temps de chargement initial < 2s
- [ ] Pagination fluide

---

## 🐛 ÉTAPE 7 : Résolution de Problèmes

### Problème : "Cannot find module 'xlsx'"
```bash
cd frontend
npm install xlsx
```

### Problème : Table audit_logs n'existe pas
```bash
psql -U postgres -d tarl_users -f database/audit-logs-schema.sql
```

### Problème : Lazy loading échoue
```javascript
// Augmenter le nombre de retry
const Page = lazyWithRetry(
  () => import('./pages/MyPage'),
  5, // 5 tentatives
  2000 // 2 secondes
);
```

### Problème : Les logs ne s'enregistrent pas
```javascript
// Vérifier la console
console.log('Audit logs locaux:', auditLogService.getLocalLogs());

// Les logs sont sauvegardés localement même si le serveur ne répond pas
```

### Problème : Import validation ne fonctionne pas
```javascript
// Vérifier le format du fichier
// Colonnes requises : Nom, Prénom, Email, Classe (pour élèves)
```

---

## 📈 ÉTAPE 8 : Monitoring Post-Installation

### A. Vérifier les Performances

```javascript
// Dans la console du navigateur
performance.getEntriesByType('navigation')[0].loadEventEnd
// Doit être < 2000ms
```

### B. Vérifier les Logs

```sql
-- Nombre de logs créés
SELECT COUNT(*) FROM audit_logs;

-- Logs des dernières 24h
SELECT * FROM recent_audit_logs;

-- Statistiques par action
SELECT action, COUNT(*) 
FROM audit_logs 
GROUP BY action;
```

### C. Vérifier le Bundle Size

```bash
cd frontend
npm run build

# Vérifier la taille dans dist/assets/
# Chaque chunk doit être < 500KB
```

---

## 🎯 ÉTAPE 9 : Configuration Avancée (Optionnel)

### A. Configurer la rétention des logs

```java
// application.properties
audit.logs.retention.days=90
audit.logs.cleanup.cron=0 0 2 * * ? # Tous les jours à 2h du matin
```

```java
// Dans AuditLogService.java
@Scheduled(cron = "${audit.logs.cleanup.cron}")
public void scheduledCleanup() {
    int days = environment.getProperty("audit.logs.retention.days", Integer.class, 90);
    cleanupOldLogs(days);
}
```

### B. Configurer les alertes

```java
@Service
public class AuditAlertService {
    
    @Autowired
    private EmailService emailService;
    
    public void checkSuspiciousActivity() {
        // Détection d'activité suspecte
        List<AuditLog> failedLogins = auditLogRepository
            .findByActionAndSuccessFalse("LOGIN", ...);
        
        if (failedLogins.size() > 10) {
            emailService.sendAlert("Tentatives de connexion suspectes détectées");
        }
    }
}
```

### C. Dashboard d'audit personnalisé

```jsx
// Ajouter dans le menu admin
<Link to="/audit-dashboard">
  📊 Dashboard d'Audit
</Link>

// Créer une page avec graphiques
import { LineChart, BarChart } from 'recharts';

<LineChart data={logsOverTime}>
  <Line dataKey="count" stroke="#8884d8" />
</LineChart>
```

---

## 🎉 ÉTAPE 10 : Validation Finale

### Tests Complets

```bash
# 1. Test de bout en bout
npm run test:e2e

# 2. Test de performance
npm run build
npm run lighthouse

# 3. Test d'accessibilité
npm run test:a11y
```

### Validation Manuelle

1. ✅ Créer un élève → Vérifier le log
2. ✅ Modifier un enseignant → Vérifier le log
3. ✅ Supprimer un utilisateur → Vérifier le log
4. ✅ Exporter des données → Vérifier le log
5. ✅ Importer avec erreurs → Vérifier la validation
6. ✅ Naviguer au clavier → Vérifier l'accessibilité
7. ✅ Tester la pagination → Vérifier les performances

---

## 📚 Documentation Complémentaire

- `PHASE_2_IMPLEMENTATION.md` - Documentation technique détaillée
- `AMELIORATIONS_GESTION_UTILISATEURS.md` - Guide des fonctionnalités
- `GUIDE_INTEGRATION.md` - Guide d'intégration général

---

## 🆘 Support

### En cas de problème

1. Consulter les logs du backend : `docker-compose logs auth-service`
2. Consulter la console du navigateur (F12)
3. Vérifier la base de données
4. Consulter la documentation

### Ressources

- Documentation React : https://react.dev/
- Documentation Spring Boot : https://spring.io/
- WCAG 2.1 Guidelines : https://www.w3.org/WAI/WCAG21/

---

## 🎊 Félicitations !

Si tous les tests passent, la **Phase 2** est maintenant complète ! 🚀

Vous disposez de :
- ✅ Pagination côté serveur performante
- ✅ Lazy loading optimisé
- ✅ Système d'audit complet
- ✅ Validation robuste
- ✅ Accessibilité WCAG 2.1

**Prochaine étape** : Phase 3 (Mode sombre, i18n, Analytics avancés) 

---

**Développé pour la Plateforme TARL**  
*Version 2.1 - Octobre 2025*

