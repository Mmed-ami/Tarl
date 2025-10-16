# 🧪 Instructions pour le Test de Jamila

**Date :** 1er octobre 2025  
**Heure :** Après correction du frontend (09:18 UTC)

---

## ⚠️ IMPORTANT

Le frontend a été **reconstruit il y a quelques minutes** avec la bonne configuration.

Si Jamila a passé un test **AVANT** ce moment, les données n'ont **PAS pu** s'enregistrer car le frontend utilisait l'ancienne URL incorrecte (`gateway-service:8080`).

---

## ✅ Procédure de Test

### Étape 1 : Fermer l'Onglet Actuel

**Fermer complètement** l'onglet du navigateur avec la plateforme TARL.

### Étape 2 : Ouvrir un NOUVEL Onglet

**Ouvrir un nouveau navigateur** ou un **nouvel onglet** et aller sur :

```
http://localhost:3001
```

### Étape 3 : Forcer le Rechargement (IMPORTANT)

Appuyer sur **`Ctrl + Shift + R`** (ou **`Ctrl + F5`**) pour forcer le navigateur à télécharger la **nouvelle version** du frontend.

### Étape 4 : Se Connecter

- **Email :** `eljaouhari-jamila.student@tarl.ma`
- **Mot de passe :** `eljaouhari2025!`

### Étape 5 : Passer un Test

1. Sélectionner une **matière** : Maths, Français, ou Arabe
2. Sélectionner un **niveau** : CE1 à CE6
3. **Répondre** aux questions
4. **Cliquer sur "Terminer le test"**

### Étape 6 : Vérifier la Console (Optionnel)

**Ouvrir la Console** (F12) et vérifier qu'il n'y a **AUCUNE erreur** :

❌ **Ne devrait PAS voir :**
```
GET http://gateway-service:8080/...
POST http://gateway-service:8080/...
net::ERR_NAME_NOT_RESOLVED
```

✅ **Devrait voir :**
```
GET http://localhost:8080/...
POST http://localhost:8080/...
Status 200 OK
```

---

## 📊 Vérification des Résultats

### Après le Test

Exécuter cette commande pour vérifier l'enregistrement :

```powershell
$env:PGPASSWORD = "SecureP@ssw0rd2023"
psql -h localhost -p 5433 -U postgres -d tarl_assessments -c "SELECT COUNT(*) as nb_reponses, subject, level FROM student_responses WHERE student_id = 627 GROUP BY subject, level;"
```

### Résultat Attendu

```
 nb_reponses | subject | level 
-------------+---------+-------
          10 | maths   | CE6
(1 ligne)
```

**Si nb_reponses > 0** → ✅ **SUCCÈS !**

### Vérifier les Résultats

```powershell
$env:PGPASSWORD = "SecureP@ssw0rd2023"
psql -h localhost -p 5433 -U postgres -d tarl_assessments -c "SELECT * FROM test_results WHERE student_id = 627 ORDER BY test_date DESC LIMIT 5;"
```

**Devrait afficher :** Score, niveau, matière, etc.

---

## 🔧 Si l'Erreur Persiste

### 1. Vérifier le Cache du Navigateur

**Vider le cache :**
- Chrome/Edge : `Ctrl + Shift + Delete` → Cocher "Images et fichiers en cache" → "Effacer"
- Firefox : `Ctrl + Shift + Delete` → Cocher "Cache" → "Effacer"

### 2. Vérifier l'URL dans la Console

**Console (F12) → Network :**

Chercher les requêtes POST vers `/api/test-results` et vérifier l'URL :
- ✅ `http://localhost:8080/api/test-results`
- ❌ `http://gateway-service:8080/api/test-results`

### 3. Essayer en Mode Incognito

**Ouvrir en navigation privée :**
- Chrome/Edge : `Ctrl + Shift + N`
- Firefox : `Ctrl + Shift + P`

Aller sur `http://localhost:3001` et refaire le test.

### 4. Vérifier le Frontend

```powershell
docker logs tarl_frontend --tail 20
```

Devrait afficher Nginx démarré sans erreur.

### 5. Vérifier les Variables d'Environnement

```powershell
docker exec tarl_frontend env | findstr VITE
```

**Résultat attendu :**
```
VITE_API_URL=http://localhost:8080/api
VITE_API_BASE_URL=http://localhost:8080
```

---

## ✅ Checklist

- [ ] Fermer l'ancien onglet
- [ ] Ouvrir un nouvel onglet
- [ ] Aller sur http://localhost:3001
- [ ] Forcer le rechargement (Ctrl+Shift+R)
- [ ] Se connecter avec les identifiants de Jamila
- [ ] Passer un test complet
- [ ] Terminer le test
- [ ] Vérifier dans la console qu'il n'y a pas d'erreur
- [ ] Exécuter la commande SQL pour vérifier l'enregistrement

---

## 🎯 État Actuel du Système

### Services
```
✅ PostgreSQL     : Port 5433 - Running
✅ Gateway        : Port 8080 - Running
✅ Auth Service   : Port 8081 - Running
✅ Assessment     : Port 8082 - Running
✅ Frontend       : Port 3001 - Running (Reconstruit à 09:18)
```

### Configuration
```
✅ docker-compose.yml : localhost:8080 (corrigé)
✅ Frontend rebuild   : Sans cache (nouvelle image)
✅ Variables env      : VITE_API_BASE_URL=http://localhost:8080
```

### Mots de Passe
```
✅ Format          : nom2025!
✅ Jamila          : eljaouhari2025!
✅ 613 étudiants   : Tous migrés
✅ PlainText       : Activé
```

---

## 📞 Support

Si après avoir suivi toutes ces étapes, le problème persiste :

1. **Capturer une capture d'écran** de la console (F12) montrant les erreurs
2. **Noter l'heure exacte** du test
3. **Vérifier les logs** :
   ```powershell
   docker logs tarl_gateway_service --tail 50
   docker logs tarl_assessment_service --tail 50
   ```

---

**Le système est prêt. Jamila peut maintenant passer le test avec succès !** 🚀

**URL :** http://localhost:3001  
**N'oubliez pas de forcer le rechargement : Ctrl+Shift+R**

