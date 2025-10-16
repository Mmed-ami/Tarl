# 🔄 Redémarrage Après Migration

## ✅ Ce qui a été fait

1. ✅ **Backend recompilé** avec `PlainTextPasswordEncoder`
2. ✅ **613 étudiants migrés** au format `nom2025!`
3. ✅ **Email de Jamila corrigé** : `eljaouhari-jamila.student@tarl.ma`

---

## 🚀 ÉTAPE FINALE : Redémarrer le Backend

Le backend est actuellement en cours d'exécution avec l'ancien système. Pour activer le nouveau système :

### Option 1 : Via le Terminal Actuel

Si le backend tourne dans un terminal PowerShell/CMD :
1. Allez dans ce terminal
2. Appuyez sur **`Ctrl+C`** pour arrêter le service
3. Redémarrez avec :
   ```powershell
   cd "C:\Users\Toshiba\Desktop\Tarl oumaima\Plateforme_Tarl\backend\auth-service"
   mvn spring-boot:run
   ```

### Option 2 : Arrêter puis Redémarrer

```powershell
# Arrêter le processus
Stop-Process -Id 12248 -Force

# Attendre 5 secondes
Start-Sleep -Seconds 5

# Redémarrer le backend
cd "C:\Users\Toshiba\Desktop\Tarl oumaima\Plateforme_Tarl\backend\auth-service"
mvn spring-boot:run
```

### Option 3 : Via Docker (si utilisé)

```powershell
docker-compose restart auth-service
```

---

## ✅ Après le Redémarrage

### Test de Connexion

**URL :** http://localhost:3001

#### Connexion de Jamila El Jaouhari
- **Email :** `eljaouhari-jamila.student@tarl.ma`
- **Mot de passe :** `eljaouhari2025!`

#### Autres Exemples
| Nom | Email | Mot de Passe |
|-----|-------|--------------|
| Ikram Argaz | argaz-ikram.student@tarl.ma | `argaz2025!` |
| Ghani Elbouhali | elbouhali-ghani.student@tarl.ma | `elbouhali2025!` |
| Fatima Zahra | zahra-fatima.student@tarl.ma | `zahra2025!` |
| Fatima Alami | alami-fatima.student@tarl.ma | `alami2025!` |

---

## 📊 Résumé Complet

### Changements Appliqués

#### Backend
- ✅ `PlainTextPasswordEncoder.java` créé
- ✅ `SecurityConfig.java` modifié
- ✅ Compilé avec succès

#### Base de Données
- ✅ 613 mots de passe migrés de BCrypt → `nom2025!`
- ✅ Email de Jamila corrigé

#### Format
- ✅ Ancien : `$2a$10$...` (BCrypt)
- ✅ Nouveau : `nom2025!` (texte clair)

---

## 🔍 Vérification

### Vérifier le Service
```powershell
# Vérifier que le service écoute sur le port 8080
netstat -ano | findstr ":8080"

# Tester l'API
curl http://localhost:8080/api/health
```

### Vérifier la Base de Données
```powershell
$env:PGPASSWORD = "SecureP@ssw0rd2023"
psql -h localhost -p 5433 -U postgres -d tarl_users -c "SELECT first_name, last_name, email, password FROM students s JOIN users u ON s.user_id = u.id WHERE last_name ILIKE '%jaouhari%';"
```

Résultat attendu :
```
 first_name | last_name  |               email               |    password     
------------+------------+-----------------------------------+-----------------
 jamila     | eljaouhari | eljaouhari-jamila.student@tarl.ma | eljaouhari2025!
```

---

## 🎯 Prochaines Étapes

1. ✅ Redémarrer le backend (en cours)
2. ⏳ Tester la connexion avec `eljaouhari-jamila.student@tarl.ma`
3. ⏳ Vérifier que d'autres étudiants peuvent se connecter

---

**Date :** 1er octobre 2025  
**Statut :** ⚠️ En attente du redémarrage du backend

