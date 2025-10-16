# 🚀 GUIDE DE MISE EN PRODUCTION - SYSTÈME TARL

**Date :** 12 octobre 2025  
**Version :** 1.0

---

## 📋 TABLE DES MATIÈRES

1. [Pré-requis](#pré-requis)
2. [Configuration Environnement](#configuration-environnement)
3. [Déploiement Backend](#déploiement-backend)
4. [Déploiement Frontend](#déploiement-frontend)
5. [Configuration Base de Données](#configuration-base-de-données)
6. [Configuration H5P](#configuration-h5p)
7. [Tests de Production](#tests-de-production)
8. [Monitoring et Maintenance](#monitoring-et-maintenance)
9. [Procédures d'Urgence](#procédures-durgence)
10. [Checklist Finale](#checklist-finale)

---

## 🔧 PRÉ-REQUIS

### Serveur
```
- OS : Ubuntu 20.04 LTS ou supérieur
- RAM : Minimum 8 GB (16 GB recommandé)
- CPU : Minimum 4 cores
- Disque : 100 GB SSD
- Bande passante : 100 Mbps
```

### Logiciels
```
✅ Java 17 ou supérieur
✅ Node.js 18 ou supérieur
✅ PostgreSQL 14 ou supérieur
✅ Nginx (serveur web)
✅ Docker (optionnel mais recommandé)
✅ Git
✅ Maven 3.8+
```

### Domaines et Certificats
```
✅ Domaine : tarl.ma (exemple)
✅ Sous-domaines :
   - api.tarl.ma (Backend)
   - app.tarl.ma (Frontend)
   - h5p.tarl.ma (Contenus interactifs)
✅ Certificats SSL (Let's Encrypt recommandé)
```

---

## ⚙️ CONFIGURATION ENVIRONNEMENT

### 1. Variables d'Environnement Backend

Créer fichier `backend/assessment-service/src/main/resources/application-prod.properties` :

```properties
# Database Configuration
spring.datasource.url=jdbc:postgresql://localhost:5432/tarl_assessments_prod
spring.datasource.username=${DB_USERNAME}
spring.datasource.password=${DB_PASSWORD}
spring.jpa.hibernate.ddl-auto=validate
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.PostgreSQLDialect

# Server Configuration
server.port=8080
server.address=0.0.0.0

# Security
jwt.secret=${JWT_SECRET}
jwt.expiration=86400000

# CORS
app.cors.allowed-origins=https://app.tarl.ma,https://tarl.ma

# Logging
logging.level.root=INFO
logging.level.com.tarl=DEBUG
logging.file.name=/var/log/tarl/assessment-service.log
logging.pattern.file=%d{yyyy-MM-dd HH:mm:ss} - %msg%n

# H5P Integration
h5p.base.url=https://h5p.tarl.ma
h5p.api.key=${H5P_API_KEY}

# Performance
spring.jpa.properties.hibernate.jdbc.batch_size=20
spring.jpa.properties.hibernate.order_inserts=true
spring.jpa.properties.hibernate.order_updates=true

# Connection Pool
spring.datasource.hikari.maximum-pool-size=10
spring.datasource.hikari.minimum-idle=5
spring.datasource.hikari.connection-timeout=30000
```

### 2. Variables d'Environnement Frontend

Créer fichier `frontend/.env.production` :

```env
REACT_APP_API_URL=https://api.tarl.ma
REACT_APP_H5P_URL=https://h5p.tarl.ma
REACT_APP_ENVIRONMENT=production
REACT_APP_VERSION=2.0
REACT_APP_ANALYTICS_ID=UA-XXXXXXXXX-X
```

### 3. Fichier de Configuration Système

Créer `/etc/tarl/config.yml` :

```yaml
environment: production

database:
  host: localhost
  port: 5432
  name: tarl_assessments_prod
  max_connections: 100
  
security:
  jwt_expiration_hours: 24
  password_policy:
    min_length: 8
    require_special_char: true
    
monitoring:
  enabled: true
  log_level: INFO
  retention_days: 90
  
backup:
  enabled: true
  frequency: daily
  retention_days: 30
  destination: /backup/tarl/
  
performance:
  cache_enabled: true
  cache_ttl_seconds: 3600
  max_concurrent_users: 500
```

---

## 🔙 DÉPLOIEMENT BACKEND

### Option 1 : Déploiement Manuel

```bash
# 1. Cloner le repository
cd /opt
git clone https://github.com/votre-org/plateforme-tarl.git
cd plateforme-tarl/backend/assessment-service

# 2. Build le projet
mvn clean package -DskipTests -Pprod

# 3. Créer le service systemd
sudo nano /etc/systemd/system/tarl-backend.service
```

Contenu du service :

```ini
[Unit]
Description=TARL Assessment Service
After=network.target postgresql.service

[Service]
Type=simple
User=tarl
WorkingDirectory=/opt/plateforme-tarl/backend/assessment-service
ExecStart=/usr/bin/java -jar target/assessment-service-2.0.jar --spring.profiles.active=prod
Restart=on-failure
RestartSec=10

Environment="DB_USERNAME=tarl_user"
Environment="DB_PASSWORD=VotreMotDePasseSecurise"
Environment="JWT_SECRET=VotreCleSecrete"
Environment="H5P_API_KEY=VotreCleH5P"

StandardOutput=journal
StandardError=journal

[Install]
WantedBy=multi-user.target
```

```bash
# 4. Activer et démarrer le service
sudo systemctl daemon-reload
sudo systemctl enable tarl-backend
sudo systemctl start tarl-backend

# 5. Vérifier le statut
sudo systemctl status tarl-backend
sudo journalctl -u tarl-backend -f
```

### Option 2 : Déploiement avec Docker

Créer `backend/assessment-service/Dockerfile` :

```dockerfile
FROM openjdk:17-jdk-slim

WORKDIR /app

COPY target/*.jar app.jar

EXPOSE 8080

ENV SPRING_PROFILES_ACTIVE=prod

ENTRYPOINT ["java", "-jar", "/app/app.jar"]
```

Créer `docker-compose.yml` :

```yaml
version: '3.8'

services:
  backend:
    build: ./backend/assessment-service
    ports:
      - "8080:8080"
    environment:
      - DB_USERNAME=${DB_USERNAME}
      - DB_PASSWORD=${DB_PASSWORD}
      - JWT_SECRET=${JWT_SECRET}
      - H5P_API_KEY=${H5P_API_KEY}
    depends_on:
      - postgres
    restart: always
    
  postgres:
    image: postgres:14
    environment:
      - POSTGRES_DB=tarl_assessments_prod
      - POSTGRES_USER=${DB_USERNAME}
      - POSTGRES_PASSWORD=${DB_PASSWORD}
    volumes:
      - postgres_data:/var/lib/postgresql/data
      - ./backup:/backup
    restart: always
    
  nginx:
    image: nginx:alpine
    ports:
      - "80:80"
      - "443:443"
    volumes:
      - ./nginx.conf:/etc/nginx/nginx.conf
      - ./ssl:/etc/nginx/ssl
      - frontend_build:/usr/share/nginx/html
    depends_on:
      - backend
    restart: always

volumes:
  postgres_data:
  frontend_build:
```

```bash
# Déployer avec Docker
docker-compose up -d

# Vérifier les logs
docker-compose logs -f backend
```

---

## 🎨 DÉPLOIEMENT FRONTEND

### 1. Build Production

```bash
cd frontend

# Installer les dépendances
npm ci --production

# Build pour production
npm run build

# Le dossier 'build/' contient les fichiers à déployer
```

### 2. Configuration Nginx

Créer `/etc/nginx/sites-available/tarl.ma` :

```nginx
# Redirection HTTP vers HTTPS
server {
    listen 80;
    server_name app.tarl.ma;
    return 301 https://$server_name$request_uri;
}

# Frontend HTTPS
server {
    listen 443 ssl http2;
    server_name app.tarl.ma;

    ssl_certificate /etc/letsencrypt/live/app.tarl.ma/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/app.tarl.ma/privkey.pem;
    ssl_protocols TLSv1.2 TLSv1.3;
    ssl_ciphers HIGH:!aNULL:!MD5;

    root /var/www/tarl/frontend;
    index index.html;

    # Gzip compression
    gzip on;
    gzip_types text/plain text/css application/json application/javascript text/xml application/xml application/xml+rss text/javascript;

    # Cache static assets
    location ~* \.(js|css|png|jpg|jpeg|gif|ico|svg|woff|woff2|ttf|eot)$ {
        expires 1y;
        add_header Cache-Control "public, immutable";
    }

    # React Router (SPA)
    location / {
        try_files $uri $uri/ /index.html;
    }
}

# Backend API HTTPS
server {
    listen 443 ssl http2;
    server_name api.tarl.ma;

    ssl_certificate /etc/letsencrypt/live/api.tarl.ma/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/api.tarl.ma/privkey.pem;

    location / {
        proxy_pass http://localhost:8080;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_cache_bypass $http_upgrade;
        
        # Timeouts
        proxy_connect_timeout 60s;
        proxy_send_timeout 60s;
        proxy_read_timeout 60s;
    }
}
```

```bash
# Activer le site
sudo ln -s /etc/nginx/sites-available/tarl.ma /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl reload nginx
```

### 3. Déployer les fichiers

```bash
# Copier les fichiers build
sudo mkdir -p /var/www/tarl
sudo cp -r frontend/build/* /var/www/tarl/frontend/
sudo chown -R www-data:www-data /var/www/tarl
```

---

## 🗄️ CONFIGURATION BASE DE DONNÉES

### 1. Installation PostgreSQL

```bash
# Installer PostgreSQL
sudo apt update
sudo apt install postgresql postgresql-contrib

# Créer utilisateur et base de données
sudo -u postgres psql

CREATE USER tarl_user WITH PASSWORD 'VotreMotDePasseSecurise';
CREATE DATABASE tarl_assessments_prod OWNER tarl_user;
GRANT ALL PRIVILEGES ON DATABASE tarl_assessments_prod TO tarl_user;
\q
```

### 2. Initialiser les données

```bash
# Copier les scripts SQL
sudo -u postgres psql -d tarl_assessments_prod < migration_nouvelle_structure_tarl.sql
sudo -u postgres psql -d tarl_assessments_prod < complete_tarl_data_insertion.sql
sudo -u postgres psql -d tarl_assessments_prod < questions_tarl_all_levels.sql
sudo -u postgres psql -d tarl_assessments_prod < questions_francais_arabe_complete.sql
sudo -u postgres psql -d tarl_assessments_prod < add_h5p_links.sql
sudo -u postgres psql -d tarl_assessments_prod < analyse_resultats_system.sql
```

### 3. Configuration PostgreSQL Production

Éditer `/etc/postgresql/14/main/postgresql.conf` :

```conf
# Performance
shared_buffers = 2GB
effective_cache_size = 6GB
maintenance_work_mem = 512MB
work_mem = 64MB
max_connections = 100

# WAL
wal_buffers = 16MB
checkpoint_completion_target = 0.9

# Logging
logging_collector = on
log_directory = '/var/log/postgresql'
log_filename = 'postgresql-%Y-%m-%d.log'
log_rotation_age = 1d
log_line_prefix = '%t [%p]: [%l-1] user=%u,db=%d,app=%a,client=%h '
log_min_duration_statement = 1000
```

### 4. Backup Automatique

Créer `/usr/local/bin/backup-tarl-db.sh` :

```bash
#!/bin/bash
DATE=$(date +"%Y%m%d_%H%M%S")
BACKUP_DIR="/backup/tarl"
DB_NAME="tarl_assessments_prod"
DB_USER="tarl_user"

mkdir -p $BACKUP_DIR

# Backup complet
PGPASSWORD=$DB_PASSWORD pg_dump -U $DB_USER $DB_NAME | gzip > $BACKUP_DIR/tarl_backup_$DATE.sql.gz

# Garder uniquement les 30 derniers jours
find $BACKUP_DIR -name "tarl_backup_*.sql.gz" -mtime +30 -delete

echo "Backup completed: $BACKUP_DIR/tarl_backup_$DATE.sql.gz"
```

```bash
# Rendre exécutable
sudo chmod +x /usr/local/bin/backup-tarl-db.sh

# Ajouter au cron (tous les jours à 2h du matin)
sudo crontab -e
0 2 * * * /usr/local/bin/backup-tarl-db.sh >> /var/log/tarl/backup.log 2>&1
```

---

## 🎨 CONFIGURATION H5P

### 1. Installation H5P

```bash
# Option 1 : H5P WordPress Plugin
# Installer WordPress sur h5p.tarl.ma
# Installer le plugin H5P
# Configurer les permissions

# Option 2 : H5P Standalone (recommandé)
cd /opt
git clone https://github.com/h5p/h5p-standalone.git
cd h5p-standalone
npm install
npm run build

# Configurer Nginx pour H5P
```

### 2. Créer les Contenus H5P

Pour chaque test, créer le contenu H5P correspondant :

**Exemple CE1 Mathématiques :**
1. Type : Question Set
2. Questions :
   - Drag and Drop : Compter les objets
   - Multiple Choice : Additions simples
   - Memory Game : Reconnaissance des chiffres

**Remplacer les liens dans la base :**

```sql
UPDATE tarl_assessments
SET h5p_link = 'https://h5p.tarl.ma/content/12345'
WHERE level='CE1' AND subject='Mathématiques';
```

---

## ✅ TESTS DE PRODUCTION

### 1. Tests Backend

```bash
# Health check
curl https://api.tarl.ma/api/teacher/tarl-tests/dashboard

# Test authentification
curl -X POST https://api.tarl.ma/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"teacher@tarl.ma","password":"test2025!"}'

# Test récupération tests
curl https://api.tarl.ma/api/teacher/tarl-tests \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

### 2. Tests Frontend

```bash
# Tester chaque page
https://app.tarl.ma/login
https://app.tarl.ma/dashboard
https://app.tarl.ma/dashboard/tests
https://app.tarl.ma/student/tests

# Tester responsive
# Utiliser Chrome DevTools pour mobile/tablette
```

### 3. Tests de Charge

Utiliser Apache JMeter ou k6 :

```javascript
// test-load.js (k6)
import http from 'k6/http';
import { check, sleep } from 'k6';

export let options = {
  stages: [
    { duration: '2m', target: 50 },  // Montée à 50 users
    { duration: '5m', target: 50 },  // Maintien à 50 users
    { duration: '2m', target: 100 }, // Montée à 100 users
    { duration: '5m', target: 100 }, // Maintien à 100 users
    { duration: '2m', target: 0 },   // Descente à 0
  ],
};

export default function () {
  let res = http.get('https://api.tarl.ma/api/teacher/tarl-tests/dashboard');
  check(res, { 'status is 200': (r) => r.status === 200 });
  sleep(1);
}
```

```bash
# Exécuter le test
k6 run test-load.js
```

---

## 📊 MONITORING ET MAINTENANCE

### 1. Monitoring Backend

```bash
# Installer Prometheus + Grafana
docker run -d -p 9090:9090 prom/prometheus
docker run -d -p 3000:3000 grafana/grafana

# Ajouter les métriques Spring Boot
# Dans pom.xml du backend
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-actuator</artifactId>
</dependency>
<dependency>
    <groupId>io.micrometer</groupId>
    <artifactId>micrometer-registry-prometheus</artifactId>
</dependency>
```

### 2. Logs Centralisés

```bash
# Installer ELK Stack (Elasticsearch, Logstash, Kibana)
# Ou utiliser une solution cloud comme Datadog, New Relic

# Configurer Logback pour JSON logs
# backend/src/main/resources/logback-spring.xml
```

### 3. Alertes

Configurer des alertes pour :
- ❌ Service backend down
- ❌ Base de données inaccessible
- ⚠️ Temps de réponse > 2s
- ⚠️ Erreurs 5xx > 10/minute
- ⚠️ Utilisation CPU > 80%
- ⚠️ Utilisation RAM > 90%
- ⚠️ Espace disque < 10%

### 4. Maintenance Régulière

**Quotidien :**
- Vérifier logs d'erreurs
- Vérifier métriques de performance

**Hebdomadaire :**
- Analyser analytics
- Vérifier backups
- Tester restauration

**Mensuel :**
- Mise à jour sécurité
- Optimisation base de données (VACUUM, REINDEX)
- Revue des performances

**Trimestriel :**
- Audit sécurité complet
- Revue architecture
- Plan de capacité

---

## 🚨 PROCÉDURES D'URGENCE

### Procédure 1 : Backend Down

```bash
# 1. Vérifier le service
sudo systemctl status tarl-backend

# 2. Vérifier les logs
sudo journalctl -u tarl-backend -n 100 --no-pager

# 3. Redémarrer le service
sudo systemctl restart tarl-backend

# 4. Si échec, vérifier la base de données
sudo systemctl status postgresql

# 5. Contacter l'équipe technique
```

### Procédure 2 : Base de Données Corrompue

```bash
# 1. Arrêter le backend
sudo systemctl stop tarl-backend

# 2. Restaurer depuis le dernier backup
gunzip < /backup/tarl/tarl_backup_YYYYMMDD_HHMMSS.sql.gz | \
  sudo -u postgres psql tarl_assessments_prod

# 3. Redémarrer les services
sudo systemctl start tarl-backend

# 4. Vérifier l'intégrité
curl https://api.tarl.ma/api/teacher/tarl-tests/dashboard
```

### Procédure 3 : Performance Dégradée

```bash
# 1. Identifier la source
# Vérifier CPU/RAM
htop

# Vérifier requêtes lentes
sudo -u postgres psql -d tarl_assessments_prod -c "
  SELECT pid, now() - pg_stat_activity.query_start AS duration, query 
  FROM pg_stat_activity 
  WHERE state = 'active' AND now() - pg_stat_activity.query_start > interval '5 seconds';
"

# 2. Optimiser
# Redémarrer le pool de connexions
sudo systemctl restart tarl-backend

# 3. Si nécessaire, augmenter les ressources
```

---

## ✅ CHECKLIST FINALE

### Avant Mise en Production

**Infrastructure :**
- [ ] Serveur provisionné et configuré
- [ ] Domaines et SSL configurés
- [ ] Firewall configuré (ports 80, 443, 5432)
- [ ] Backup automatique configuré

**Backend :**
- [ ] Code déployé et testé
- [ ] Variables d'environnement configurées
- [ ] Service systemd créé et activé
- [ ] Logs configurés
- [ ] Health check fonctionnel

**Frontend :**
- [ ] Build production réussi
- [ ] Fichiers déployés sur serveur
- [ ] Nginx configuré
- [ ] Certificat SSL actif
- [ ] Toutes les pages accessibles

**Base de Données :**
- [ ] PostgreSQL installé et configuré
- [ ] Base de données créée
- [ ] Données initialisées (tests, objectifs, questions)
- [ ] Vues analytiques créées
- [ ] Backup testé et fonctionnel

**H5P :**
- [ ] Plateforme H5P installée
- [ ] Contenus créés pour tous les tests
- [ ] Liens mis à jour dans la base
- [ ] Tests H5P fonctionnels

**Monitoring :**
- [ ] Monitoring backend configuré
- [ ] Logs centralisés configurés
- [ ] Alertes configurées
- [ ] Dashboard monitoring accessible

**Sécurité :**
- [ ] Pare-feu activé
- [ ] SSL/TLS configuré
- [ ] Mots de passe forts
- [ ] Accès restreints (SSH, DB)
- [ ] Audit sécurité effectué

**Tests :**
- [ ] Tests fonctionnels réussis
- [ ] Tests de charge réussis
- [ ] Tests de backup/restauration réussis
- [ ] Tests de montée en charge réussis

**Documentation :**
- [ ] Guide utilisateur créé
- [ ] Guide administrateur créé
- [ ] Procédures d'urgence documentées
- [ ] Contacts support définis

**Formation :**
- [ ] Enseignants formés
- [ ] Administrateurs formés
- [ ] Support technique prêt
- [ ] FAQ préparée

---

## 🎉 GO LIVE !

Une fois tous les éléments cochés :

1. ✅ Annonce officielle aux utilisateurs
2. ✅ Période de support renforcé (première semaine)
3. ✅ Monitoring intensif (premiers jours)
4. ✅ Collecte feedback utilisateurs
5. ✅ Ajustements rapides si nécessaire

---

**Bonne mise en production ! 🚀🎓**

**Document rédigé le :** 12 octobre 2025

