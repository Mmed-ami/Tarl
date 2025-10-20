# 🎯 Guide de Test - Plateforme TARL CE6 MVP

> Guide complet pour tester la plateforme avant votre PFE

---

## ✅ État Actuel de la Plateforme

### Services Opérationnels
- ✅ **9 conteneurs Docker actifs**
- ✅ **PostgreSQL** (port 5433) - healthy
- ✅ **Redis** (port 6379) - healthy
- ✅ **Frontend** accessible sur http://localhost:3001
- ✅ **API Gateway** sur http://localhost:8080
- ✅ **Tous les microservices** opérationnels

### Données CE6 Complètes
- ✅ **3 tests actifs** : Arabe, Français, Mathématiques
- ✅ **30 objectifs** (10 par test)
- ✅ **90 questions** (30 par test - 3 niveaux de difficulté)
- ✅ **132 étudiants CE6** actifs
- ✅ **3 enseignants** (1 par matière)

---

## 🧪 Plan de Test Structuré

### 1️⃣ Test de Connexion (Frontend)

#### Accéder à la plateforme
```
URL: http://localhost:3001
```

#### Comptes de test disponibles

**Directeur (Accès complet)**
- Email: `abderrahmane.elbouhali@tarl.ma`
- Mot de passe: `elbouhali2025!`
- Rôle: Vue d'ensemble complète

**Enseignant Mathématiques**
- Email: `rachid.mamoun-teacher@tarl.ma`
- Nom: Rachid Mamoun
- Matière: Mathématiques CE6

**Enseignant Français**
- Email: `loubna.mansouri-teacher@tarl.ma`
- Nom: Loubna Mansouri
- Matière: Français CE6

**Enseignant Arabe**
- Email: `hanane.mani-teacher@tarl.ma`
- Nom: Hanane Mani
- Matière: Arabe CE6

**Étudiant CE6** (exemples)
- Email: `D197009710@tarl.ma` (بسمة ايت عمر)
- Email: `D197082657@tarl.ma` (اسيد بوعلي)
- Email: `D198009726@tarl.ma` (فردوس بيباوي)

**⚠️ Note:** Vérifiez les mots de passe des utilisateurs dans la base de données.

---

### 2️⃣ Test de Passage d'un Test CE6

#### Scénario: Étudiant passe un test de Mathématiques

1. **Connexion étudiant**
   - Se connecter avec un compte étudiant CE6
   - Vérifier l'affichage du tableau de bord étudiant

2. **Sélection du test**
   - Aller dans "Tests disponibles"
   - Sélectionner: "Test de Positionnement Mathématiques CE6"
   - Vérifier les informations du test (30 questions, durée, etc.)

3. **Passage du test**
   - Démarrer le test
   - Répondre aux questions (3 niveaux de difficulté)
   - Vérifier que toutes les 30 questions s'affichent correctement
   - Soumettre les réponses

4. **Résultats attendus**
   - Affichage du score global
   - Détail par objectif (10 objectifs)
   - Détermination du niveau (Faible/Moyen/Fort)
   - Recommandation de parcours personnalisé

---

### 3️⃣ Test Vue Enseignant

#### Scénario: Enseignant consulte les résultats

1. **Connexion enseignant**
   - Se connecter avec `rachid.mamoun-teacher@tarl.ma`
   - Accéder au tableau de bord enseignant

2. **Vue de la classe**
   - Liste des élèves CE6
   - Statut des tests (passés/non passés)
   - Scores moyens

3. **Détail d'un élève**
   - Cliquer sur un élève ayant passé le test
   - Voir les résultats détaillés:
     - Score global
     - Score par objectif
     - Niveau déterminé
     - Parcours assigné

4. **Statistiques**
   - Distribution des niveaux dans la classe
   - Objectifs les plus réussis/échoués
   - Progression dans le temps

---

### 4️⃣ Test Vue Directeur

#### Scénario: Directeur analyse les performances CE6

1. **Connexion directeur**
   - Se connecter avec `abderrahmane.elbouhali@tarl.ma`
   - Accéder au tableau de bord directeur

2. **Vue d'ensemble CE6**
   - Nombre total d'élèves CE6: 132
   - Nombre de tests passés
   - Taux de réussite global

3. **Comparaison par matière**
   - Mathématiques CE6
   - Français CE6
   - Arabe CE6
   - Identifier les matières problématiques

4. **Comparaison par classe**
   - Classement des classes
   - Identification des classes en difficulté

---

## 🔍 Points Critiques à Vérifier

### Base de données

```bash
# Vérifier les tests CE6
docker exec tarl_postgres psql -U postgres -d tarl_assessments -c "SELECT id, level, subject, test_name FROM placement_tests WHERE level = 'CE6';"

# Compter les questions par matière
docker exec tarl_postgres psql -U postgres -d tarl_assessments -c "SELECT pt.subject, COUNT(q.id) as nb_questions FROM placement_tests pt LEFT JOIN objectives o ON pt.id = o.placement_test_id LEFT JOIN questions q ON o.id = q.objective_id WHERE pt.level = 'CE6' GROUP BY pt.subject;"

# Vérifier les étudiants CE6
docker exec tarl_postgres psql -U postgres -d tarl_users -c "SELECT COUNT(*) FROM students WHERE class_level = 'CE6' AND status = 'ACTIVE';"
```

### API Gateway

```bash
# Test de santé
curl http://localhost:8080/api/health

# Test d'authentification (à adapter avec bon mot de passe)
curl -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"rachid.mamoun-teacher@tarl.ma","password":"YOUR_PASSWORD"}'
```

### Frontend

```bash
# Vérifier que le frontend répond
curl -I http://localhost:3001

# Devrait retourner: HTTP/1.1 200 OK
```

---

## 🚨 Problèmes Potentiels et Solutions

### Problème 1: "Cannot connect to database"
**Solution:**
```bash
docker-compose restart postgres
docker-compose logs postgres
```

### Problème 2: "Service not responding"
**Solution:**
```bash
docker-compose ps
docker-compose restart [service-name]
docker-compose logs [service-name]
```

### Problème 3: "Authentification échouée"
**Solution:**
- Vérifier que les mots de passe sont corrects dans la base
- Vérifier que le JWT secret est le même partout
- Regarder les logs: `docker logs tarl_user_service`

### Problème 4: "Questions ne s'affichent pas"
**Solution:**
```bash
# Vérifier les questions en base
docker exec tarl_postgres psql -U postgres -d tarl_assessments -c "SELECT COUNT(*) FROM questions;"
# Devrait retourner 90 pour CE6
```

---

## 📊 Checklist Finale pour le PFE

### Fonctionnalités à Démontrer

- [ ] **Connexion** (Étudiant, Enseignant, Directeur)
- [ ] **Passage d'un test CE6 complet** (30 questions)
- [ ] **Affichage des résultats** avec détail par objectif
- [ ] **Détermination du niveau** (algorithme TARL)
- [ ] **Attribution d'un parcours personnalisé** (3 parcours)
- [ ] **Vue enseignant** - Suivi des élèves
- [ ] **Vue directeur** - Analytics et statistiques
- [ ] **Interface bilingue** (Français/Arabe)
- [ ] **Responsive design** (Mobile/Tablette/Desktop)

### Documents à Préparer

- [ ] Captures d'écran de chaque interface
- [ ] Vidéo de démonstration (5-10 minutes)
- [ ] Présentation PowerPoint avec flux utilisateur
- [ ] Rapport technique (architecture, technologies, base de données)
- [ ] Schéma d'architecture des microservices
- [ ] Diagrammes de séquence (passage test, authentification)

---

## 🎓 Scénario de Démonstration PFE (10 minutes)

### Minute 0-2: Introduction
- Présenter la méthodologie TARL
- Expliquer l'objectif: enseignement au bon niveau
- Annoncer le MVP: CE6 complet

### Minute 2-4: Démonstration Étudiant
- Connexion d'un étudiant
- Sélection du test de Mathématiques CE6
- Montrer 3-4 questions (différents niveaux)
- Soumettre et voir les résultats

### Minute 4-6: Démonstration Enseignant
- Connexion enseignant
- Consulter la liste des élèves
- Voir les résultats détaillés d'un élève
- Montrer les statistiques de classe

### Minute 6-8: Démonstration Directeur
- Connexion directeur
- Vue d'ensemble CE6 (132 élèves)
- Comparaison des 3 matières
- Identifier les points d'amélioration

### Minute 8-10: Architecture Technique
- Montrer le schéma des microservices
- Expliquer la base de données (6 bases)
- Docker Compose et scalabilité
- Possibilités d'extension (CE1-CE5)

---

## 🔧 Commandes de Maintenance

### Démarrer la plateforme
```bash
cd D:\STIDRAK\Plateforme_Tarl
docker-compose up -d
```

### Vérifier l'état
```bash
docker-compose ps
```

### Voir les logs
```bash
docker-compose logs -f
```

### Redémarrer un service
```bash
docker-compose restart [service-name]
```

### Arrêter la plateforme
```bash
docker-compose down
```

### Backup de la base de données
```bash
docker exec tarl_postgres pg_dump -U postgres tarl_assessments > backup_ce6_$(date +%Y%m%d).sql
```

---

## 📞 Support Rapide

### Logs importants
```bash
# Gateway
docker logs tarl_gateway_service --tail 100

# User Service (Auth)
docker logs tarl_user_service --tail 100

# Assessment Service
docker logs tarl_assessment_service --tail 100

# Frontend
docker logs tarl_frontend --tail 100
```

### Accès PostgreSQL
```bash
docker exec -it tarl_postgres psql -U postgres -d tarl_assessments
```

### Accès Redis
```bash
docker exec -it tarl_redis redis-cli
```

---

**BON COURAGE POUR VOTRE PFE ! 🎓**

La plateforme est prête. Concentrez-vous sur la démonstration et la présentation de la valeur ajoutée de votre travail.

