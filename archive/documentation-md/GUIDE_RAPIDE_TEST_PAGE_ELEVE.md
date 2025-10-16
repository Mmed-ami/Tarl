# 🚀 Guide Rapide - Test de la Page Élève

## ⚡ Démarrage Rapide (5 minutes)

### Étape 1: Lancer la Vérification Automatique
```bash
# Double-cliquez sur ce fichier:
test-page-eleve.bat

# OU exécutez dans PowerShell:
.\test-page-eleve.ps1
```

Ce script vérifie automatiquement:
- ✅ Services backend (Auth, Assessment)
- ✅ Frontend React
- ✅ Base de données PostgreSQL
- ✅ Données de test
- ✅ Fichiers du projet

---

### Étape 2: Démarrer les Services (si nécessaire)

#### **A. Services Backend**

**Méthode 1 - Script automatique** (Recommandé):
```bash
# Exécutez le script de démarrage:
.\demarrer-plateforme.bat
```

**Méthode 2 - Manuel**:
```bash
# Terminal 1 - Auth Service
cd backend/auth-service
mvn spring-boot:run

# Terminal 2 - Assessment Service
cd backend/assessment-service
mvn spring-boot:run
```

#### **B. Frontend React**
```bash
cd frontend
npm run dev
```

Accès: http://localhost:5173

---

### Étape 3: Importer les Données (si nécessaire)

#### **A. Importer le Test CE6 Mathématiques**
```bash
psql -U postgres -d tarl_assessments -f database/import_test_ce6_maths_complete.sql
```

#### **B. Initialiser les Équipes Pédagogiques**
```bash
psql -U postgres -d tarl_users -f initialiser_equipes_pedagogiques.sql
```

---

### Étape 4: Tester la Page Élève

1. **Accéder à la page de connexion**:
   - URL: http://localhost:5173/login

2. **Se connecter avec un compte élève**:
   - Email: [email de l'élève]
   - Mot de passe: `nomfamille2025!`
   - Exemple: `alami2025!`

3. **Vérifier les fonctionnalités**:
   - ✅ Nom affiché
   - ✅ Citation motivationnelle
   - ✅ Carte "Prochaine Étape"
   - ✅ 4 statistiques
   - ✅ "Mes Professeurs"
   - ✅ Objectif hebdomadaire
   - ✅ Graphique de progression
   - ✅ Badges
   - ✅ Tests récents
   - ✅ Tests disponibles

4. **Tester le Test CE6 Maths**:
   - Cliquer sur "Commencer" dans la carte CE6 Maths
   - Répondre à quelques questions
   - Soumettre le test
   - Vérifier les résultats

---

## 🔍 Vérifications Rapides

### Vérifier les Services
```bash
# Auth Service
curl http://localhost:8080/actuator/health

# Assessment Service
curl http://localhost:8082/actuator/health

# Frontend
curl http://localhost:5173
```

### Vérifier la Base de Données
```bash
# Connexion
psql -U postgres

# Vérifier les tests
\c tarl_assessments
SELECT * FROM placement_tests WHERE subject='maths' AND level='ce6';

# Vérifier les équipes
\c tarl_users
SELECT * FROM level_teams;
```

---

## 🐛 Résolution des Problèmes Courants

### Problème: Services backend ne démarrent pas
```bash
# Vérifier les ports
netstat -ano | findstr "8080"
netstat -ano | findstr "8082"

# Tuer les processus si nécessaire
taskkill /PID [PID] /F
```

### Problème: Frontend ne démarre pas
```bash
# Réinstaller les dépendances
cd frontend
rm -rf node_modules
npm install
npm run dev
```

### Problème: PostgreSQL ne répond pas
```bash
# Vérifier le service
Get-Service -Name "postgresql*"

# Démarrer le service
Start-Service postgresql*
```

### Problème: Page élève vide
1. Ouvrir la console développeur (F12)
2. Vérifier les erreurs dans la console
3. Vérifier l'onglet Network pour voir les requêtes API
4. Vérifier que les services backend répondent

---

## 📊 Liste de Contrôle Complète

### Infrastructure
- [ ] PostgreSQL en cours d'exécution
- [ ] Base `tarl_assessments` créée
- [ ] Base `tarl_users` créée
- [ ] Auth Service démarré (Port 8080)
- [ ] Assessment Service démarré (Port 8082)
- [ ] Frontend démarré (Port 5173)

### Données
- [ ] Test CE6 Maths importé
- [ ] Équipes pédagogiques configurées
- [ ] Comptes élèves créés
- [ ] Comptes enseignants créés

### Page Élève
- [ ] Page accessible via /student-home
- [ ] Connexion fonctionnelle
- [ ] Nom de l'élève affiché
- [ ] Citation motivationnelle affichée
- [ ] Statistiques affichées (4 cartes)
- [ ] "Mes Professeurs" affiché
- [ ] Objectif hebdomadaire affiché
- [ ] Graphique visible (si données disponibles)
- [ ] Badges affichés (si débloqués)
- [ ] Tests disponibles visibles
- [ ] Bouton "Commencer" fonctionnel

### Tests
- [ ] Test CE6 Maths se charge
- [ ] Questions affichées correctement
- [ ] Réponses peuvent être soumises
- [ ] Résultats affichés après soumission
- [ ] Scores enregistrés en base de données

---

## 🎯 Statut Attendu

Après avoir suivi ce guide, vous devriez avoir:

✅ **Infrastructure**: Tous les services démarrés
✅ **Données**: Tests et équipes configurés
✅ **Page Élève**: Toutes les fonctionnalités actives
✅ **Tests**: Au moins le test CE6 Maths fonctionnel

---

## 📞 Support

Pour plus de détails, consultez:
- `VERIFICATION_FONCTIONNALITES_PAGE_ELEVE.md` - Documentation complète
- `DEMARRAGE_ULTRA_RAPIDE.md` - Guide de démarrage général
- `GUIDE_TEST_COMPLET.md` - Guide des tests

---

## ⏱️ Temps Estimé

- **Vérification**: 2 minutes
- **Démarrage des services**: 5 minutes
- **Import des données**: 3 minutes
- **Tests manuels**: 5 minutes

**Total**: ~15 minutes pour une vérification complète

