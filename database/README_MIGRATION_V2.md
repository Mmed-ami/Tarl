# 🚀 Migration TARL_ASSESSMENTS V2 - Guide Rapide

## ✅ Ce qui a été fait

- ✅ Suppression de 13 anciens fichiers SQL redondants
- ✅ Suppression de 15 tables en double (3 systèmes différents)
- ✅ Création nouveau schéma avec 10 tables alignées sur la logique TARL
- ✅ Création de 5 nouvelles entités Java
- ✅ Création de 5 repositories JPA
- ✅ Création de 8 DTOs
- ✅ Création de 2 services (LearningPathService, ClusteringService)
- ✅ Initialisation de 9 parcours d'apprentissage pour CE6

## 📦 Fichiers Créés

### Scripts SQL
1. `drop-old-assessments-tables.sql` - Suppression anciennes tables
2. `schema-tarl-assessments-v2.sql` - Nouveau schéma complet
3. `init-learning-paths-ce6.sql` - Parcours d'apprentissage CE6
4. `migration-assessments-v1-to-v2.sql` - **Script principal**

### Documentation
- `RESTRUCTURATION_TARL_ASSESSMENTS_COMPLETE.md` - Documentation complète

## 🎯 Logique Implémentée

### Structure des Tests
- **10 objectifs** d'apprentissage par test
- **3 questions** par objectif (facile, moyenne, difficile)
- **30 questions** total par test

### Parcours Différenciés
Après chaque test, algorithme K-means affecte l'élève à 1 des 3 parcours :

1. **Parcours 1** : Renforcement des bases (score < 50%)
2. **Parcours 2** : Consolidation intermédiaire (score 50-80%)
3. **Parcours 3** : Maîtrise et enrichissement (score > 80%)

## 🚀 Exécution de la Migration

### Option 1 : Migration Automatique (Recommandée)

```bash
# Se connecter à PostgreSQL
psql -U postgres

# Exécuter le script de migration complet
\c tarl_assessments
\i database/migration-assessments-v1-to-v2.sql
```

Ce script fait tout automatiquement :
1. Sauvegarde données existantes
2. Supprime anciennes tables
3. Crée nouveau schéma
4. Initialise parcours CE6
5. Restaure données
6. Vérifie résultats

### Option 2 : Migration Manuelle (Étape par étape)

```bash
# 1. Supprimer anciennes tables
\i database/drop-old-assessments-tables.sql

# 2. Créer nouveau schéma
\i database/schema-tarl-assessments-v2.sql

# 3. Initialiser parcours CE6
\i database/init-learning-paths-ce6.sql
```

## ✅ Vérification

```sql
-- Vérifier les 10 tables
SELECT table_name FROM information_schema.tables 
WHERE table_schema = 'public' AND table_type = 'BASE TABLE'
ORDER BY table_name;

-- Devrait afficher :
-- clustering_analysis
-- learning_paths
-- objectives
-- placement_tests
-- questions
-- student_answers
-- student_levels
-- student_path_assignments
-- test_results
-- test_sessions

-- Vérifier les 9 parcours CE6
SELECT subject, path_number, path_name FROM learning_paths WHERE level = 'CE6';

-- Devrait afficher :
-- maths      | 1 | Renforcement des bases mathématiques
-- maths      | 2 | Consolidation des compétences mathématiques
-- maths      | 3 | Maîtrise et enrichissement mathématique
-- arabe      | 1 | تعزيز الأساسيات - Renforcement...
-- arabe      | 2 | التوطيد المتوسط - Consolidation...
-- arabe      | 3 | الإتقان والإثراء - Maîtrise...
-- francais   | 1 | Renforcement des bases en français
-- francais   | 2 | Consolidation des compétences en français
-- francais   | 3 | Maîtrise et enrichissement en français
```

## 🔧 Redémarrage du Backend

```bash
# Redémarrer le service avec les nouvelles entités
docker-compose restart assessment-service

# Vérifier les logs
docker-compose logs -f assessment-service
```

## 📊 Nouvelles Tables

| Table | Description |
|-------|-------------|
| `placement_tests` | Tests par niveau (CE1-CE6) et matière |
| `objectives` | 10 objectifs d'apprentissage par test |
| `questions` | 3 questions par objectif (30 total) |
| `test_sessions` | Sessions quand élève passe un test |
| `student_answers` | Réponses détaillées de l'élève |
| `test_results` | Résultats globaux avec scores détaillés |
| `student_levels` | Niveaux administratif et pédagogique |
| `learning_paths` | 3 parcours différenciés par niveau/matière |
| `student_path_assignments` | Affectations élèves → parcours |
| `clustering_analysis` | Analyse K-means pour affectation |

## 📝 Prochaines Étapes

1. ✅ Exécuter la migration
2. ✅ Vérifier les tables et parcours
3. ✅ Redémarrer assessment-service
4. ⏳ Importer les questions CE6 (540 questions)
5. ⏳ Tester les endpoints
6. ⏳ Valider le flux complet élève

## 🆘 En cas de problème

### Erreur "Table already exists"
```sql
-- Supprimer manuellement les anciennes tables
\i database/drop-old-assessments-tables.sql
```

### Erreur "Permission denied"
```bash
# Se connecter en tant que superuser
psql -U postgres
```

### Vérifier les contraintes
```sql
-- Lister toutes les contraintes
SELECT conname, contype, conrelid::regclass 
FROM pg_constraint 
WHERE conrelid::regclass::text LIKE '%placement%' 
   OR conrelid::regclass::text LIKE '%learning%';
```

## 📖 Documentation Complète

Voir `RESTRUCTURATION_TARL_ASSESSMENTS_COMPLETE.md` pour :
- Architecture détaillée
- Logique de clustering K-means
- Flux complet élève
- Nouveaux endpoints
- Guide développeur

---

**Auteur** : Restructuration TARL  
**Date** : 16 octobre 2025  
**Version** : V2.0

