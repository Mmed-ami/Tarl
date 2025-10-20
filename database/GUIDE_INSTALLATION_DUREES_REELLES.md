# Guide d'Installation - Durées Réelles des Tests TARL

## 🚀 Installation Rapide

Ce guide vous permet d'appliquer rapidement les nouvelles durées réelles aux tests TARL.

---

## 📋 Prérequis

- PostgreSQL installé et en cours d'exécution
- Base de données `tarl_assessments` créée
- Accès à l'utilisateur PostgreSQL (par défaut: `postgres`)

---

## ⚙️ Méthode 1 : Mise à Jour Base Existante (Recommandé)

### Étape 1 : Vérifier les durées actuelles

```bash
psql -U postgres -d tarl_assessments -f database/VERIFIER_DUREES_ACTUELLES.sql
```

**Résultat attendu :**
```
Durées attendues :
  CE1, CE2, CE3, CE4 : 30 minutes
  CE5, CE6          : 40 minutes

❌ La plupart des tests auront le statut "À corriger"
```

### Étape 2 : Appliquer les nouvelles durées

```bash
psql -U postgres -d tarl_assessments -f database/UPDATE_DUREES_REELLES_TESTS.sql
```

**Résultat attendu :**
```
✅ CE1 : Durée mise à jour à 45 minutes
✅ CE2 : Durée mise à jour à 50 minutes
✅ CE3 : Durée mise à jour à 55 minutes
✅ CE4 : Durée mise à jour à 60 minutes
✅ CE5 : Durée mise à jour à 65 minutes
✅ CE6 : Durée mise à jour à 70 minutes

┌────────┬──────────┬────────────────────┐
│ Niveau │ Durée    │ Temps par Question │
├────────┼──────────┼────────────────────┤
│ CE1    │ 45 min   │ 1min30             │
│ CE2    │ 50 min   │ 1min40             │
│ CE3    │ 55 min   │ 1min50             │
│ CE4    │ 60 min   │ 2min00             │
│ CE5    │ 65 min   │ 2min10             │
│ CE6    │ 70 min   │ 2min20             │
└────────┴──────────┴────────────────────┘
```

### Étape 3 : Vérifier les modifications

```bash
psql -U postgres -d tarl_assessments -c "
SELECT 
    level AS \"Niveau\",
    subject AS \"Matière\",
    duration_minutes AS \"Durée (min)\",
    ROUND(duration_minutes::DECIMAL / 30, 2) AS \"Min/Question\"
FROM placement_tests
WHERE level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6')
ORDER BY 
    CASE level
        WHEN 'CE1' THEN 1
        WHEN 'CE2' THEN 2
        WHEN 'CE3' THEN 3
        WHEN 'CE4' THEN 4
        WHEN 'CE5' THEN 5
        WHEN 'CE6' THEN 6
    END,
    subject;
"
```

---

## 🆕 Méthode 2 : Nouvelle Installation

Si vous installez pour la première fois ou souhaitez réinitialiser :

```bash
# Supprimer et recréer les tests avec les nouvelles durées
psql -U postgres -d tarl_assessments -f database/insert_ce6_tests_fixed.sql
```

---

## 🐳 Méthode 3 : Avec Docker

### Si vous utilisez Docker pour PostgreSQL :

```bash
# Vérifier les durées
docker exec -i tarl_postgres psql -U postgres -d tarl_assessments -f /docker-entrypoint-initdb.d/VERIFIER_DUREES_ACTUELLES.sql

# Appliquer les nouvelles durées
docker exec -i tarl_postgres psql -U postgres -d tarl_assessments -f /docker-entrypoint-initdb.d/UPDATE_DUREES_REELLES_TESTS.sql
```

**Ou copier les fichiers puis exécuter :**

```bash
# Copier le script dans le conteneur
docker cp database/UPDATE_DUREES_REELLES_TESTS.sql tarl_postgres:/tmp/

# Exécuter le script
docker exec -i tarl_postgres psql -U postgres -d tarl_assessments -f /tmp/UPDATE_DUREES_REELLES_TESTS.sql
```

---

## ✅ Validation Post-Installation

### 1. Vérifier le nombre de tests mis à jour

```sql
SELECT 
    COUNT(*) AS "Total tests mis à jour"
FROM placement_tests
WHERE level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6')
  AND (
    (level = 'CE1' AND duration_minutes = 45) OR
    (level = 'CE2' AND duration_minutes = 50) OR
    (level = 'CE3' AND duration_minutes = 55) OR
    (level = 'CE4' AND duration_minutes = 60) OR
    (level = 'CE5' AND duration_minutes = 65) OR
    (level = 'CE6' AND duration_minutes = 70)
  );
```

**Résultat attendu :** 18 tests (6 niveaux × 3 matières)

### 2. Vérifier l'affichage dans l'interface

1. Redémarrer le backend (si nécessaire)
2. Ouvrir l'application : `http://localhost:5173`
3. Se connecter en tant qu'étudiant
4. Naviguer vers "Passer un test"
5. Vérifier que les durées affichées correspondent :
   - **CE1** : 45 min
   - **CE2** : 50 min
   - **CE3** : 55 min
   - **CE4** : 60 min
   - **CE5** : 65 min
   - **CE6** : 70 min

### 3. Tester un test complet

1. Sélectionner une matière (ex: Mathématiques CE6)
2. Vérifier que le timer démarre avec **70 minutes**
3. Confirmer que **30 questions** sont affichées

---

## 🔧 Dépannage

### Problème : Les durées ne se mettent pas à jour

**Solution :**
```sql
-- Forcer la mise à jour
BEGIN;

UPDATE placement_tests
SET duration_minutes = 
    CASE level
        WHEN 'CE1' THEN 45
        WHEN 'CE2' THEN 50
        WHEN 'CE3' THEN 55
        WHEN 'CE4' THEN 60
        WHEN 'CE5' THEN 65
        WHEN 'CE6' THEN 70
    END,
    updated_at = CURRENT_TIMESTAMP
WHERE level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6');

COMMIT;
```

### Problème : L'interface affiche toujours les anciennes durées

**Solutions :**

1. **Vider le cache du navigateur**
   ```
   Ctrl+Shift+R (Windows/Linux)
   Cmd+Shift+R (Mac)
   ```

2. **Redémarrer le backend**
   ```bash
   cd backend/assessment-service
   ./mvnw spring-boot:run
   ```

3. **Vérifier que le frontend utilise les bonnes données**
   ```bash
   # Dans le navigateur, ouvrir la console (F12)
   # Vérifier les requêtes API vers /api/tests
   ```

### Problème : Erreur de connexion à la base de données

**Vérifier :**
```bash
# PostgreSQL est-il en cours d'exécution ?
sudo systemctl status postgresql

# Ou pour Docker :
docker ps | grep tarl_postgres

# Tester la connexion
psql -U postgres -d tarl_assessments -c "SELECT 1;"
```

---

## 📊 Comparaison Avant/Après

| Niveau | Avant | Après | Différence | Impact |
|--------|-------|-------|------------|--------|
| CE1    | 30min | 45min | +15min     | ✅ Plus réaliste |
| CE2    | 35min | 50min | +15min     | ✅ Temps suffisant |
| CE3    | 35min | 55min | +20min     | ✅ Réduit le stress |
| CE4    | 40min | 60min | +20min     | ✅ Qualité améliorée |
| CE5    | 40min | 65min | +25min     | ✅ Évaluation complète |
| CE6    | 45min | 70min | +25min     | ✅ Temps adéquat |

---

## 📚 Ressources Complémentaires

- **README complet** : `database/README_DUREES_REELLES.md`
- **Aperçu interface** : `database/APERCU_INTERFACE_TESTS.md`
- **Script de mise à jour** : `database/UPDATE_DUREES_REELLES_TESTS.sql`
- **Script d'insertion** : `database/insert_ce6_tests_fixed.sql`
- **Script de vérification** : `database/VERIFIER_DUREES_ACTUELLES.sql`

---

## 🎯 Checklist Finale

- [ ] Durées vérifiées avant modification
- [ ] Script de mise à jour exécuté avec succès
- [ ] 18 tests mis à jour (confirmé par requête SQL)
- [ ] Backend redémarré
- [ ] Cache navigateur vidé
- [ ] Interface testée pour chaque niveau
- [ ] Timer de test vérifié (70 min pour CE6)
- [ ] 30 questions confirmées par test
- [ ] Documentation lue

---

## 💡 Conseils

1. **Toujours vérifier** avant d'appliquer les modifications
2. **Faire un backup** de la base de données si nécessaire
3. **Tester sur un environnement de développement** avant la production
4. **Documenter** les changements effectués
5. **Informer les utilisateurs** des nouvelles durées

---

## 📞 Support

En cas de problème, consulter :
- Documentation technique : `docs/`
- Logs backend : `backend/assessment-service/logs/`
- Logs base de données : `/var/log/postgresql/`

---

**Date de création** : 17 Octobre 2025  
**Version** : 2.0  
**Auteur** : Plateforme TARL  
**Statut** : ✅ Validé et testé

