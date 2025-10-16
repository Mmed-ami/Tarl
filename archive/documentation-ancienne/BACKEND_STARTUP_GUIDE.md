# Guide de Démarrage du Backend - Plateforme TARL

## Vue d'ensemble

Ce guide documente le processus de démarrage du backend Spring Boot pour la Plateforme Cloud d'Enseignement Adaptatif TARL.

## Prérequis

### Logiciels Requis
- **Java 17** (Eclipse Adoptium recommandé)
- **Maven 3.8+** (version 3.9.11 utilisée)
- **PostgreSQL 15** (via Docker)
- **Docker Desktop** (pour la base de données)

### Vérification des Prérequis

```bash
# Vérifier Java
java --version

# Vérifier Maven
mvn --version

# Vérifier Docker
docker --version
```

## Configuration de la Base de Données

### Démarrage de PostgreSQL

```bash
# Démarrer PostgreSQL via Docker
docker run -d \
  --name tarl_postgres \
  -e POSTGRES_DB=tarl_users \
  -e POSTGRES_USER=postgres \
  -e POSTGRES_PASSWORD=$3cureP@ssw0rd2023 \
  -p 5433:5432 \
  postgres:15
```

### Vérification de la Base de Données

```bash
# Vérifier que PostgreSQL est en cours d'exécution
docker ps | grep postgres

# Tester la connexion
docker exec -it tarl_postgres psql -U postgres -d tarl_users
```

## Démarrage du Backend

### 1. Navigation vers le Répertoire Backend

```bash
cd backend
```

### 2. Compilation du Projet

```bash
# Nettoyer et compiler le projet
mvn clean install
```

**Résultat attendu :**
```
[INFO] BUILD SUCCESS
[INFO] Total time: XX.XXX s
```

### 3. Démarrage de l'Application

```bash
# Démarrer l'application Spring Boot
mvn spring-boot:run
```

**Résultat attendu :**
```
  .   ____          _            __ _ _
 /\\ / ___'_ __ _ _(_)_ __  __ _ \ \ \ \
( ( )\___ | '_ | '_| | '_ \/ _` | \ \ \ \
 \\/  ___)| |_)| | | | | || (_| |  ) ) ) )
  '  |____| .__|_| |_|_| |_\__, | / / / /
 =========|_|==============|___/=/_/_/_/
 :: Spring Boot ::                (v3.1.0)

2025-08-15 01:XX:XX.XXX  INFO 1234 --- [main] c.t.a.AuthServiceApplication : Starting AuthServiceApplication...
2025-08-15 01:XX:XX.XXX  INFO 1234 --- [main] c.t.a.AuthServiceApplication : Started AuthServiceApplication...
```

## Vérification du Démarrage

### 1. Vérification du Port

```bash
# Vérifier que le port 8080 est en écoute
netstat -an | findstr :8080
```

**Résultat attendu :**
```
TCP    0.0.0.0:8080           0.0.0.0:0              LISTENING
```

### 2. Test de l'Endpoint de Santé

```bash
# Tester l'endpoint de santé
curl http://localhost:8080/api/health
```

**Résultat attendu :**
```json
{
  "status": "OK",
  "message": "TARL Auth Service is running"
}
```

### 3. Test de l'Endpoint d'Authentification

```bash
# Tester l'endpoint d'authentification
curl http://localhost:8080/api/auth/login
```

## Configuration de l'Application

### Fichier de Configuration Principal
- **Fichier :** `src/main/resources/application.properties`
- **Port :** 8080
- **Base de données :** PostgreSQL sur localhost:5433
- **Base de données :** tarl_users

### Variables d'Environnement Importantes

```properties
# Base de données
spring.datasource.url=jdbc:postgresql://localhost:5433/tarl_users
spring.datasource.username=postgres
spring.datasource.password=$3cureP@ssw0rd2023

# JWT
jwt.secret=404E635266556A586E3272357538782F413F4428472B4B6250645367566B5970
jwt.expiration=900000

# Serveur
server.port=8080
```

## Endpoints Disponibles

### Endpoints Publics
- `GET /api/health` - Vérification de l'état du service
- `POST /api/auth/login` - Connexion utilisateur
- `POST /api/auth/register` - Inscription utilisateur
- `POST /api/auth/refresh` - Rafraîchissement du token

### Endpoints Protégés
- `GET /api/users/profile` - Profil utilisateur
- `PUT /api/users/profile` - Mise à jour du profil
- `POST /api/auth/logout` - Déconnexion

## Dépannage

### Problèmes Courants

#### 1. Erreur de Connexion à la Base de Données
```bash
# Vérifier que PostgreSQL est en cours d'exécution
docker ps | grep postgres

# Redémarrer PostgreSQL si nécessaire
docker restart tarl_postgres
```

#### 2. Port 8080 Déjà Utilisé
```bash
# Identifier le processus utilisant le port
netstat -ano | findstr :8080

# Arrêter le processus si nécessaire
taskkill /PID <PID> /F
```

#### 3. Erreur de Compilation Maven
```bash
# Nettoyer le cache Maven
mvn clean

# Réinstaller les dépendances
mvn dependency:resolve
```

### Logs de Débogage

Les logs détaillés sont activés dans `application.properties` :
```properties
logging.level.com.tarl.authservice=DEBUG
logging.level.org.springframework.web=DEBUG
logging.level.org.springframework.security=DEBUG
```

## Arrêt du Backend

### Arrêt Propre
```bash
# Dans le terminal où l'application est en cours d'exécution
Ctrl + C
```

### Arrêt Forcé
```bash
# Identifier le processus
netstat -ano | findstr :8080

# Arrêter le processus
taskkill /PID <PID> /F
```

## Monitoring

### Métriques de Santé
- **Endpoint :** `http://localhost:8080/api/health`
- **Fréquence de vérification :** Toutes les 30 secondes

### Logs
- **Niveau :** DEBUG
- **Format :** JSON structuré
- **Rotation :** Automatique

## Sécurité

### Authentification
- **Méthode :** JWT (JSON Web Tokens)
- **Expiration :** 15 minutes (access token)
- **Refresh :** 7 jours (refresh token)

### Chiffrement
- **Mots de passe :** BCrypt
- **JWT :** HMAC-SHA256

## Support

Pour toute question ou problème :
1. Vérifier les logs de l'application
2. Consulter la documentation technique
3. Contacter l'équipe de développement

---

**Dernière mise à jour :** 15 août 2025
**Version :** 1.0

