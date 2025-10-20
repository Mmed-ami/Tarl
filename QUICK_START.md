# 🚀 Guide de Démarrage Rapide - Plateforme TARL

> Démarrez la plateforme TARL en **5 minutes** avec Docker !

---

## ⚡ Démarrage Express

### Étape 1 : Cloner et accéder au projet

```bash
git clone https://github.com/votre-repo/plateforme-tarl.git
cd plateforme-tarl
```

### Étape 2 : Lancer avec Docker

```bash
docker-compose up -d
```

### Étape 3 : Accéder à la plateforme

Ouvrez votre navigateur : **http://localhost:3001**

---

## 🎓 Comptes de test prêts

### Directeur (Accès complet)
- **Email:** `abderrahmane.elbouhali@tarl.ma`
- **Mot de passe:** `elbouhali2025!`

### Enseignant (Gestion de classe)
- **Email:** `salima.bougar-enseignant@tarl.ma`
- **Mot de passe:** `bougar2025!`

### Étudiant (Passer des tests)
- **Email:** `hicham.oukas@tarl.ma`
- **Mot de passe:** `oukas2025!`

---

## ✅ Vérifier que tout fonctionne

### 1. Services Docker actifs

```bash
docker-compose ps
```

**Vous devez voir 9 conteneurs running :**
- ✅ tarl_postgres (Base de données)
- ✅ tarl_redis (Cache)
- ✅ tarl_gateway_service (Port 8080)
- ✅ tarl_user_service (Port 8081)
- ✅ tarl_assessment_service (Port 8082)
- ✅ tarl_ai_service (Port 8083)
- ✅ tarl_content_service (Port 8084)
- ✅ tarl_analytics_service (Port 8085)
- ✅ tarl_frontend (Port 3001)

### 2. Base de données

```bash
docker exec -it tarl_postgres psql -U postgres -d tarl_assessments
```

Ensuite tapez :
```sql
SELECT COUNT(*) FROM placement_tests;  -- Devrait retourner 18
\q  -- Pour quitter
```

### 3. API Gateway

Ouvrez : http://localhost:8080/actuator/health

**Réponse attendue:** `{"status":"UP"}`

---

## 📊 Fonctionnalités disponibles

### En tant qu'Étudiant

1. **Passer un test de positionnement**
   - Connexion avec compte étudiant
   - Sélectionner matière (Maths/Français/Arabe)
   - Répondre aux 30 questions
   - Voir résultats et parcours recommandé

2. **Voir mes résultats**
   - Scores par objectif
   - Progression dans le temps
   - Parcours personnalisé

### En tant qu'Enseignant

1. **Gérer ma classe**
   - Voir liste des élèves
   - Consulter les résultats
   - Créer des groupes pédagogiques

2. **Suivre la progression**
   - Statistiques par élève
   - Statistiques par objectif
   - Identifier les difficultés

### En tant que Directeur

1. **Vue d'ensemble**
   - Toutes les classes
   - Tous les enseignants
   - Tous les élèves

2. **Analytics**
   - Taux de réussite global
   - Comparaison entre niveaux
   - Exportation de données

---

## 🔧 Commandes utiles

### Arrêter la plateforme

```bash
docker-compose down
```

### Redémarrer après modifications

```bash
docker-compose down
docker-compose up -d --build
```

### Voir les logs d'un service

```bash
# Tous les services
docker-compose logs -f

# Un service spécifique
docker-compose logs -f tarl_assessment_service
```

### Accéder à PostgreSQL

```bash
docker exec -it tarl_postgres psql -U postgres -d tarl_assessments
```

### Vider et recréer les bases

```bash
docker-compose down -v  # Attention : efface les données !
docker-compose up -d
```

---

## 🐛 Problèmes fréquents

### Erreur : Port déjà utilisé

**Symptôme:** `Error: bind: address already in use`

**Solution:**
```bash
# Arrêter les services en conflit
netstat -ano | findstr :8080  # Windows
lsof -i :8080  # Mac/Linux

# Ou changer les ports dans docker-compose.yml
```

### Erreur : Cannot connect to database

**Solution:**
```bash
# Attendre que PostgreSQL soit prêt
docker-compose logs tarl_postgres

# Devrait afficher : "database system is ready to accept connections"
```

### Frontend : 404 ou Page blanche

**Solution:**
```bash
# Rebuild le frontend
docker-compose up -d --build frontend
```

### Services ne démarrent pas

**Solution:**
```bash
# Vérifier les logs
docker-compose logs

# Nettoyer et redémarrer
docker-compose down
docker system prune -a
docker-compose up -d --build
```

---

## 📦 Structure des ports

| Service | Port | URL |
|---------|------|-----|
| **Frontend** | 3001 | http://localhost:3001 |
| **API Gateway** | 8080 | http://localhost:8080 |
| **User Service** | 8081 | http://localhost:8081 |
| **Assessment** | 8082 | http://localhost:8082 |
| **AI Service** | 8083 | http://localhost:8083 |
| **Content** | 8084 | http://localhost:8084 |
| **Analytics** | 8085 | http://localhost:8085 |
| **PostgreSQL** | 5433 | localhost:5433 |
| **Redis** | 6379 | localhost:6379 |

---

## 📚 Documentation complète

- **README principal:** [README.md](./README.md)
- **Architecture BDD:** [STRUCTURE_BASE_DONNEES_TARL.md](./STRUCTURE_BASE_DONNEES_TARL.md)
- **Scripts database:** [database/README.md](./database/README.md)

---

## 💡 Prochaines étapes

1. ✅ Explorer l'interface avec les comptes de test
2. ✅ Passer un test en tant qu'étudiant
3. ✅ Consulter les résultats en tant qu'enseignant
4. ✅ Explorer le tableau de bord directeur
5. ✅ Lire la documentation complète

---

## 🆘 Besoin d'aide ?

- Consulter les [logs](#commandes-utiles)
- Vérifier [les problèmes fréquents](#-problèmes-fréquents)
- Lire la [documentation complète](./README.md)

---

**Bon démarrage ! 🎓**

La plateforme TARL est maintenant opérationnelle et prête à être utilisée.

