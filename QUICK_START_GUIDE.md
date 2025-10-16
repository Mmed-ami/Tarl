# 🚀 QUICK START GUIDE - SYSTÈME TARL

**Pour démarrer rapidement avec le système TARL**

---

## ✅ CE QUI EST PRÊT

```
✅ 18 tests de positionnement (CE1→CE6, 3 matières)
✅ 180 objectifs pédagogiques (10 par test)
✅ 180 questions d'évaluation (10 par test)
✅ 18 liens H5P interactifs
✅ Système d'analyse avancé (12 vues SQL)
✅ Documentation complète
✅ Données de test pour validation
```

---

## 🏃 DÉMARRAGE RAPIDE (DÉVELOPPEMENT)

### Étape 1 : Base de Données (5 minutes)

```bash
# 1. Créer la base
psql -U postgres -c "CREATE DATABASE tarl_assessments;"

# 2. Initialiser les données (exécuter dans l'ordre)
cd C:\Users\Toshiba\Desktop\STIDRAK\Plateforme_Tarl

psql -U postgres -d tarl_assessments -f migration_nouvelle_structure_tarl.sql
psql -U postgres -d tarl_assessments -f complete_tarl_data_insertion.sql
psql -U postgres -d tarl_assessments -f questions_tarl_all_levels.sql
psql -U postgres -d tarl_assessments -f questions_francais_arabe_complete.sql
psql -U postgres -d tarl_assessments -f add_h5p_links.sql
psql -U postgres -d tarl_assessments -f analyse_resultats_system.sql

# 3. Optionnel : Ajouter données de test
psql -U postgres -d tarl_assessments -f insert_test_data.sql
```

### Étape 2 : Backend (2 minutes)

```bash
cd backend/assessment-service
mvn spring-boot:run
```

✅ Backend accessible sur : http://localhost:8080

### Étape 3 : Frontend (2 minutes)

```bash
cd frontend
npm install
npm start
```

✅ Frontend accessible sur : http://localhost:3000

---

## 📊 TESTER LE SYSTÈME

### Vérifier la Base de Données

```sql
-- Connexion
psql -U postgres -d tarl_assessments

-- Vérifications rapides
SELECT COUNT(*) FROM tarl_assessments;        -- Doit retourner 18
SELECT COUNT(*) FROM tarl_objectives;         -- Doit retourner 180
SELECT COUNT(*) FROM tarl_questions;          -- Doit retourner 180
SELECT COUNT(*) FROM tarl_assessments WHERE h5p_link IS NOT NULL; -- Doit retourner 18

-- Analytics (si données de test insérées)
SELECT * FROM v_analyse_globale;
SELECT * FROM v_performance_par_matiere;
```

### Tester les API

```bash
# Dashboard stats
curl http://localhost:8080/api/teacher/tarl-tests/dashboard

# Tous les tests
curl http://localhost:8080/api/teacher/tarl-tests

# Tests par matière
curl http://localhost:8080/api/teacher/tarl-tests/subject/Mathématiques

# Analytics
curl http://localhost:8080/api/teacher/tarl-tests/analytics
```

### Tester le Frontend

1. Ouvrir http://localhost:3000
2. Se connecter (utilisateur enseignant)
3. Accéder à `/dashboard/tests`
4. Vérifier :
   - ✅ Statistiques affichées
   - ✅ Filtres fonctionnels
   - ✅ Tests listés
   - ✅ Résultats visibles (si données de test)

---

## 📚 STRUCTURE DES TESTS

### Mathématiques
```
CE1 : Comptage, addition, soustraction
CE2 : Opérations, nombres jusqu'à 1000
CE3 : Multiplication, division, géométrie
CE4 : Fractions, périmètres, tableaux
CE5 : Décimaux, proportionnalité
CE6 : Équations, pourcentages
```

### Français
```
CE1 : Lettres, syllabes, mots
CE2 : Phrases, vocabulaire, écriture
CE3 : Grammaire, conjugaison
CE4 : Analyse, orthographe, rédaction
CE5 : COD/COI, textes narratifs
CE6 : Analyse de texte, rédaction avancée
```

### Arabe
```
CE1 : الحروف والحركات
CE2 : القراءة والكتابة
CE3 : القواعد الأساسية
CE4 : الفهم والتعبير
CE5 : التحليل والشعر
CE6 : النحو المتقدم
```

---

## 🔄 PROCESSUS D'ÉVALUATION

```
1. Élève démarre au niveau de sa classe
   ↓
2. Passe un test (10 questions, 20-30 min)
   ↓
3. Score calculé + Analyse par objectif
   ↓
4. Score ≥ 70% → Monte niveau supérieur
   Score < 70% → Descend niveau inférieur
   ↓
5. Parcours recommandé :
   - Parcours 1 (< 60%)
   - Parcours 2 (60-80%)
   - Parcours 3 (> 80%)
   ↓
6. Niveau validé → Enregistré dans système
```

---

## 📊 ANALYTICS DISPONIBLES

**12 Vues Analytiques Créées :**

```sql
v_analyse_globale              -- Vue d'ensemble
v_performance_par_niveau       -- CE1→CE6
v_performance_par_matiere      -- Maths/Français/Arabe
v_analyse_erreurs              -- Erreurs fréquentes
v_objectifs_difficiles         -- Objectifs < 70%
v_temps_passage                -- Durées moyennes
v_eleves_suivi_necessaire      -- Élèves en difficulté
v_distribution_parcours        -- Parcours 1/2/3
v_efficacite_tests             -- Pouvoir discriminant
v_progression_eleves           -- Évolution
v_rapport_complet              -- Export complet
```

**Exemples d'utilisation :**

```sql
-- Performance globale
SELECT * FROM v_analyse_globale;

-- Tests les plus difficiles
SELECT * FROM v_performance_par_niveau ORDER BY taux_reussite_pct ASC;

-- Élèves à suivre
SELECT * FROM v_eleves_suivi_necessaire;

-- Erreurs à travailler
SELECT * FROM v_analyse_erreurs LIMIT 10;
```

---

## 🎯 ENDPOINTS API PRINCIPAUX

**Dashboard & Stats :**
```
GET  /api/teacher/tarl-tests/dashboard        # Statistiques
GET  /api/teacher/tarl-tests/analytics        # Analytics avancés
```

**Gestion des Tests :**
```
GET  /api/teacher/tarl-tests                  # Tous les tests
GET  /api/teacher/tarl-tests/ongoing          # Tests en cours
GET  /api/teacher/tarl-tests/subject/{subject}# Par matière
GET  /api/teacher/tarl-tests/level/{level}    # Par niveau
```

**Résultats :**
```
GET  /api/teacher/tarl-tests/results          # Tous (avec filtres)
GET  /api/teacher/tarl-tests/results/{id}     # Détail
```

**Questions :**
```
GET  /api/teacher/tarl-tests/questions        # Toutes (avec filtres)
```

**Actions :**
```
PATCH /api/teacher/tarl-tests/{id}/status     # Activer/Désactiver
```

---

## 📖 DOCUMENTATION COMPLÈTE

**Guides Techniques :**
- 📄 `README_TARL_SYSTEM.md` - Vue d'ensemble du système
- 📄 `GUIDE_MISE_EN_PRODUCTION.md` - Déploiement production
- 📄 `GUIDE_MISE_A_JOUR_TESTS_TARL.md` - Mise à jour système

**Guides Pédagogiques :**
- 📄 `REVISION_PEDAGOGIQUE_QUESTIONS.md` - Révision des questions
- 📄 `GUIDE_TEST_SYSTEME_COMPLET.md` - Scénarios de test

**Rapports & Synthèses :**
- 📄 `SYNTHESE_FINALE_COMPLETE.md` - Synthèse complète
- 📄 `RESULTATS_FINALISATION_TARL.md` - Résultats finaux
- 📄 `ETAT_FINAL_DONNEES_TARL_COMPLET.md` - État des données

---

## ⚙️ CONFIGURATION

### Variables d'Environnement Backend

```properties
# Database
spring.datasource.url=jdbc:postgresql://localhost:5432/tarl_assessments
spring.datasource.username=postgres
spring.datasource.password=votre_mdp

# Server
server.port=8080

# JWT
jwt.secret=votre_secret
jwt.expiration=86400000
```

### Variables d'Environnement Frontend

```env
REACT_APP_API_URL=http://localhost:8080
REACT_APP_H5P_URL=https://h5p.tarl.ma
```

---

## 🐛 DÉPANNAGE RAPIDE

### Backend ne démarre pas
```bash
# Vérifier Java
java -version  # Doit être ≥ 17

# Vérifier la base de données
psql -U postgres -d tarl_assessments -c "SELECT 1"

# Vérifier les logs
cd backend/assessment-service
mvn spring-boot:run
# Lire les messages d'erreur
```

### Frontend ne démarre pas
```bash
# Vérifier Node
node -v  # Doit être ≥ 18

# Réinstaller dépendances
rm -rf node_modules package-lock.json
npm install

# Démarrer
npm start
```

### Base de données vide
```bash
# Réexécuter les scripts dans l'ordre
psql -U postgres -d tarl_assessments -f migration_nouvelle_structure_tarl.sql
psql -U postgres -d tarl_assessments -f complete_tarl_data_insertion.sql
psql -U postgres -d tarl_assessments -f questions_tarl_all_levels.sql
psql -U postgres -d tarl_assessments -f questions_francais_arabe_complete.sql
psql -U postgres -d tarl_assessments -f add_h5p_links.sql
```

---

## 🎯 PROCHAINES ÉTAPES

### 1. Remplacer les liens H5P (Urgent)
```sql
-- Exemple de mise à jour
UPDATE tarl_assessments
SET h5p_link = 'https://votre-domaine.com/h5p/content/12345'
WHERE level='CE1' AND subject='Mathématiques';
```

### 2. Tester avec de vrais utilisateurs
- Créer des comptes élèves/enseignants
- Faire passer des tests réels
- Collecter feedback

### 3. Analyser les résultats
```sql
SELECT * FROM v_analyse_globale;
SELECT * FROM v_performance_par_matiere;
SELECT * FROM v_objectifs_difficiles;
```

### 4. Ajuster selon besoins
- Modifier questions problématiques
- Ajuster seuils de réussite
- Enrichir contenus H5P

### 5. Déployer en production
- Suivre `GUIDE_MISE_EN_PRODUCTION.md`
- Commencer avec un pilote
- Monitorer intensivement

---

## 📞 SUPPORT

Pour toute question :
- 📚 Consulter la documentation complète
- 🔍 Vérifier les logs (backend/frontend)
- 💬 Contacter l'équipe technique

---

## ✅ CHECKLIST DE VÉRIFICATION

**Avant de démarrer :**
- [ ] PostgreSQL installé et en cours d'exécution
- [ ] Java 17+ installé
- [ ] Node.js 18+ installé
- [ ] Maven installé
- [ ] Base de données créée et initialisée

**Après démarrage :**
- [ ] Backend accessible (http://localhost:8080)
- [ ] Frontend accessible (http://localhost:3000)
- [ ] API répond correctement
- [ ] Tests visibles dans l'interface
- [ ] Analytics fonctionnent

**Pour production :**
- [ ] Domaines configurés
- [ ] SSL/HTTPS activé
- [ ] Liens H5P remplacés
- [ ] Backup automatique configuré
- [ ] Monitoring activé

---

**🚀 Vous êtes prêt ! Le système TARL est opérationnel ! 🎓**

---

**Date :** 12 octobre 2025  
**Version :** 2.0

