# 🎯 Tests TARL - Guide d'Utilisation

## Vue d'ensemble

Le système de tests de positionnement TARL permet d'évaluer les compétences des élèves en mathématiques et de les positionner dans le niveau approprié selon la méthodologie TARL.

## 🚀 Démarrage Rapide

### 1. Initialisation de la Base de Données

#### Option A: Script PowerShell (Recommandé)
```powershell
.\init-placement-tests.ps1
```

#### Option B: Script Batch
```cmd
init-placement-tests.bat
```

#### Option C: Manuel
```sql
-- 1. Créer les tables
\i database/placement-tests-schema.sql

-- 2. Insérer les données
\i database/placement-tests-questions.sql
```

### 2. Démarrer les Services

```bash
# Backend (Assessment Service)
cd backend/assessment-service
mvn spring-boot:run

# Frontend
cd frontend
npm start
```

### 3. Accéder à l'Interface

- Interface d'administration supprimée
- **Tests pour Élèves**: http://localhost:3001/placement-test

## 📊 Structure des Tests

### Niveaux de Compétence

| Niveau | Description | Questions | Durée | Objectifs |
|--------|-------------|-----------|-------|-----------|
| **Pré-bases** | Numération élémentaire | 8 | 15 min | 3 |
| **Débutant** | Opérations de base | 10 | 20 min | 4 |
| **Intermédiaire** | Opérations avec retenue | 12 | 20 min | 4 |
| **Avancé** | Nombres jusqu'à 999 999 | 15 | 25 min | 5 |
| **Excellent** | Problèmes complexes | 10 | 25 min | 3 |

### Logique de Positionnement

- **Démarrage**: Niveau "Débutant" par défaut
- **Progression**: Montée si score ≥ 70%
- **Régression**: Descente si échec à 2+ objectifs
- **Finalisation**: Niveau final déterminé et sauvegardé

## 🎮 Utilisation

### Pour les Administrateurs

1. Accès interface supprimé
2. **Sélectionner une matière**: Mathématiques, Français, Arabe
3. **Gérer les tests**: Créer, modifier, dupliquer, supprimer
4. **Consulter les statistiques**: Tests créés, actifs, passages

### Pour les Élèves

1. **Accéder aux tests**: http://localhost:3001/placement-test
2. **Sélectionner une matière**: Mathématiques (autres en préparation)
3. **Passer le test**: Questions à choix multiples avec timer
4. **Voir les résultats**: Score, objectifs, niveau final

## 🔧 Configuration

### Base de Données

Modifiez les paramètres dans les scripts d'initialisation :

```powershell
$DB_HOST = "localhost"
$DB_PORT = "5432"
$DB_NAME = "tarl_assessments"
$DB_USER = "postgres"
$DB_PASSWORD = "password"
```

### API Backend

Les endpoints sont disponibles sur le port 8080 :

- `GET /api/placement-tests/subject/{subject}` - Lister les tests
- `GET /api/placement-tests/{testId}` - Obtenir un test avec questions
- `POST /api/placement-tests/start` - Démarrer une session
- `POST /api/placement-tests/student/{studentId}/subject/{subject}/process-result` - Traiter un résultat

## 📁 Structure des Fichiers

```
├── database/
│   ├── placement-tests-schema.sql      # Schéma des tables
│   ├── placement-tests-questions.sql   # Questions de test
│   └── init-placement-tests.sql        # Script d'initialisation
├── backend/assessment-service/
│   ├── entity/                         # Entités JPA
│   ├── dto/                           # Objets de transfert
│   ├── repository/                    # Repositories
│   ├── service/                       # Services métier
│   └── controller/                    # Contrôleurs REST
├── frontend/src/
│   ├── pages/
│   │   ├── PlacementTestPage.jsx      # Page élève
│   │   └── AdminPlacementTestsPage.jsx # Page admin
│   ├── components/
│   │   └── PlacementTestComponent.jsx # Composant de test
│   └── services/
│       └── placementTestService.js    # Service frontend
└── init-placement-tests.ps1           # Script d'initialisation
```

## 🐛 Dépannage

### Problèmes Courants

1. **Erreur de connexion à la base de données**
   - Vérifiez que PostgreSQL est démarré
   - Vérifiez les paramètres de connexion
   - Vérifiez que la base `tarl_assessments` existe

2. **Tests non visibles dans l'interface**
   - Vérifiez que les données ont été insérées
   - Vérifiez que le backend est démarré
   - Vérifiez les logs du navigateur

3. **Erreurs lors du passage de test**
   - Vérifiez que l'utilisateur est connecté
   - Vérifiez que l'API backend répond
   - Vérifiez les permissions de l'utilisateur

### Logs Utiles

```bash
# Backend
tail -f backend/assessment-service/logs/application.log

# Frontend (Console du navigateur)
F12 > Console
```

## 🔄 Mise à Jour

Pour ajouter de nouveaux tests ou modifier les existants :

1. **Modifier la base de données**:
   ```sql
   -- Ajouter un nouveau test
   INSERT INTO placement_tests (subject, level, level_display_name, ...) VALUES (...);
   
   -- Ajouter des questions
   INSERT INTO placement_test_questions (test_id, objective_id, ...) VALUES (...);
   ```

2. **Redémarrer les services**:
   ```bash
   # Backend
   mvn spring-boot:run
   
   # Frontend
   npm start
   ```

## 📈 Statistiques

Le système collecte automatiquement :

- Nombre de tests passés par élève
- Scores obtenus par niveau
- Temps passé sur chaque test
- Objectifs réussis/échoués
- Évolution des niveaux

## 🎯 Prochaines Étapes

- [ ] Implémentation des tests de Français
- [ ] Implémentation des tests d'Arabe
- [ ] Interface de création de tests
- [ ] Export des résultats
- [ ] Intégration avec l'IA pour le regroupement

## 📞 Support

Pour toute question ou problème :

1. Vérifiez ce guide
2. Consultez les logs
3. Vérifiez la configuration
4. Contactez l'équipe de développement

---

**Version**: 1.0.0  
**Dernière mise à jour**: Décembre 2024  
**Compatibilité**: PostgreSQL 12+, Node.js 16+, Java 17+
