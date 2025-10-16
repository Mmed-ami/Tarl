# 🧪 GUIDE DE TEST COMPLET - SYSTÈME TARL

**Date :** 12 octobre 2025  
**Objectif :** Tester le système avec des scénarios réels

---

## 📋 SCÉNARIOS DE TEST

### Scénario 1 : Test d'un élève CE3 en Mathématiques

**Profil de l'élève :**
- Nom : Amina Alami
- Niveau de classe : CE3
- Objectif : Déterminer son niveau réel en Mathématiques

**Étapes du test :**
1. ✅ L'élève se connecte à la plateforme
2. ✅ Il accède au test de positionnement CE3 - Mathématiques
3. ✅ Il passe le test (10 questions)
4. ✅ Le système enregistre ses réponses
5. ✅ Le système calcule le score et détermine le niveau
6. ✅ Si score ≥ 70% → recommande CE4
7. ✅ Si score < 70% → recommande CE2

**Résultats attendus :**
- Score calculé automatiquement
- Niveau recommandé basé sur le score
- Parcours adapté suggéré (Parcours 1, 2 ou 3)
- Analyse des erreurs par objectif

---

### Scénario 2 : Enseignant consulte les résultats

**Profil de l'enseignant :**
- Nom : M. Bennani
- Rôle : Enseignant de Mathématiques

**Actions à tester :**
1. ✅ Se connecter au dashboard enseignant
2. ✅ Accéder à `/dashboard/tests`
3. ✅ Voir les statistiques globales
4. ✅ Consulter les tests en cours
5. ✅ Voir les résultats par élève
6. ✅ Filtrer par matière, niveau, statut
7. ✅ Exporter les résultats en CSV/PDF
8. ✅ Analyser les performances par objectif

**Résultats attendus :**
- Dashboard responsive et intuitif
- Statistiques en temps réel
- Filtres fonctionnels
- Export réussi
- Analytics détaillés

---

### Scénario 3 : Session adaptative complète

**Profil de l'élève :**
- Nom : Youssef Idrissi
- Niveau de classe : CE4
- Test : Français

**Parcours adaptatif :**

**Étape 1 : Test CE4 - Français**
- Résultat : 65% (échec)
- → Système recommande : Descendre à CE3

**Étape 2 : Test CE3 - Français**
- Résultat : 55% (échec)
- → Système recommande : Descendre à CE2

**Étape 3 : Test CE2 - Français**
- Résultat : 78% (réussite)
- → **Niveau validé : CE2**
- → Parcours recommandé : Parcours 2 (Intermédiaire)

**Résultats attendus :**
- Session enregistrée dans `tarl_sessions`
- 3 résultats dans `tarl_results`
- Niveau final dans `tarl_student_levels`
- Recommandation de parcours personnalisée

---

## 🔧 TESTS TECHNIQUES

### Test 1 : API Endpoints

```bash
# Health check
curl http://localhost:8080/api/teacher/tarl-tests/health

# Dashboard stats
curl http://localhost:8080/api/teacher/tarl-tests/dashboard

# Tests en cours
curl http://localhost:8080/api/teacher/tarl-tests/ongoing

# Tous les tests
curl http://localhost:8080/api/teacher/tarl-tests

# Tests par matière
curl http://localhost:8080/api/teacher/tarl-tests/subject/Mathématiques

# Tests par niveau
curl http://localhost:8080/api/teacher/tarl-tests/level/CE3

# Questions
curl http://localhost:8080/api/teacher/tarl-tests/questions?subject=Français

# Résultats avec filtres
curl "http://localhost:8080/api/teacher/tarl-tests/results?level=CE3&subject=Mathématiques"

# Analytics
curl http://localhost:8080/api/teacher/tarl-tests/analytics

# Détails d'un résultat
curl http://localhost:8080/api/teacher/tarl-tests/results/1

# Changer statut d'un test
curl -X PATCH "http://localhost:8080/api/teacher/tarl-tests/1/status?active=false"
```

### Test 2 : Performance de la base de données

```sql
-- Test de performance : Récupérer tous les résultats
EXPLAIN ANALYZE
SELECT r.*, a.level, a.subject
FROM tarl_results r
JOIN tarl_assessments a ON r.assessment_id = a.assessment_id
WHERE r.student_id = 1001;

-- Test : Compter les élèves par niveau
EXPLAIN ANALYZE
SELECT validated_level, COUNT(*) 
FROM tarl_student_levels 
WHERE is_current = TRUE 
GROUP BY validated_level;

-- Test : Questions par difficulté
SELECT difficulty_level, COUNT(*) 
FROM tarl_questions 
GROUP BY difficulty_level;
```

### Test 3 : Frontend

**Pages à tester :**
1. ✅ Page de connexion
2. ✅ Dashboard enseignant
3. ✅ Page `/dashboard/tests`
4. ✅ Interface élève - Liste des tests
5. ✅ Interface élève - Passage d'un test
6. ✅ Page de résultats

**Vérifications :**
- [ ] Responsive design (mobile, tablette, desktop)
- [ ] Chargement des données
- [ ] Affichage correct des statistiques
- [ ] Filtres fonctionnels
- [ ] Graphiques analytics
- [ ] Messages d'erreur appropriés

---

## 📊 CRITÈRES DE VALIDATION

### ✅ Critères Fonctionnels

**Tests TARL :**
- [ ] Les 18 tests sont visibles et accessibles
- [ ] Les questions s'affichent correctement
- [ ] Le score est calculé automatiquement
- [ ] Le niveau est recommandé correctement
- [ ] Le parcours est suggéré selon les erreurs

**Dashboard Enseignant :**
- [ ] Statistiques précises et à jour
- [ ] Filtres fonctionnent correctement
- [ ] Export CSV/PDF réussi
- [ ] Analytics affichent les bonnes données
- [ ] Tests en cours affichés en temps réel

**Session Adaptative :**
- [ ] Navigation entre niveaux fonctionne
- [ ] Historique des tests enregistré
- [ ] Niveau final validé correctement
- [ ] Recommandations pertinentes

### ✅ Critères de Performance

- [ ] Temps de chargement < 2 secondes
- [ ] API répond en < 500ms
- [ ] Base de données optimisée (index utilisés)
- [ ] Pas de fuite mémoire
- [ ] Support de 100+ utilisateurs simultanés

### ✅ Critères de Sécurité

- [ ] Authentification obligatoire
- [ ] Tokens JWT valides
- [ ] Accès restreint selon le rôle
- [ ] Données élèves protégées
- [ ] Logs d'audit activés

---

## 🐛 BUGS POTENTIELS À VÉRIFIER

### Base de données
- [ ] Contraintes de clés étrangères respectées
- [ ] Pas de doublons dans les résultats
- [ ] Transactions ACID respectées
- [ ] Index utilisés correctement

### Backend
- [ ] Gestion des erreurs correcte
- [ ] Validation des données entrantes
- [ ] Pas d'exception non gérée
- [ ] Logs suffisants pour le debug

### Frontend
- [ ] Pas d'erreur console JavaScript
- [ ] Chargement des données asynchrone
- [ ] États de chargement affichés
- [ ] Messages d'erreur utilisateur friendly

---

## 📝 CHECKLIST DE TEST

### Avant de commencer
- [ ] Base de données initialisée avec les données
- [ ] Backend démarré (port 8080)
- [ ] Frontend démarré (port 3000)
- [ ] Comptes de test créés (élèves et enseignants)

### Tests élève
- [ ] Connexion réussie
- [ ] Liste des tests affichée
- [ ] Passage d'un test complet
- [ ] Score affiché correctement
- [ ] Recommandation pertinente

### Tests enseignant
- [ ] Connexion réussie
- [ ] Dashboard chargé correctement
- [ ] Statistiques précises
- [ ] Filtres fonctionnels
- [ ] Export réussi
- [ ] Analytics affichés

### Tests administrateur
- [ ] Gestion des tests (activer/désactiver)
- [ ] Consultation des logs
- [ ] Export global des données
- [ ] Statistiques système

---

## 🎯 MÉTRIQUES DE SUCCÈS

### KPIs à mesurer

**Utilisation :**
- Nombre de tests passés par jour
- Taux de complétion des tests
- Temps moyen par test
- Nombre d'élèves actifs

**Performance :**
- Taux de réussite par niveau
- Distribution des niveaux validés
- Objectifs les plus difficiles
- Temps de réponse moyen

**Qualité :**
- Taux de satisfaction utilisateurs
- Bugs reportés
- Temps de résolution
- Disponibilité du système (uptime)

---

## 📞 SUPPORT & DOCUMENTATION

### En cas de problème

**Vérifier :**
1. Les logs backend : `backend/assessment-service/logs/`
2. Les logs frontend : Console navigateur
3. Les logs base de données : PostgreSQL logs
4. L'état des services : `systemctl status`

**Commandes utiles :**
```bash
# Vérifier le backend
curl http://localhost:8080/api/teacher/tarl-tests/health

# Vérifier la base de données
psql -U postgres -d tarl_assessments -c "SELECT COUNT(*) FROM tarl_assessments;"

# Redémarrer les services
cd backend/assessment-service && mvn spring-boot:run
cd frontend && npm start
```

---

**Bonne chance pour les tests ! 🚀**

