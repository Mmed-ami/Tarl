# 🧪 GUIDE DE TEST MANUEL - SERVICE PYTHON AI

## ⚠️ Important

Si le démarrage automatique n'a pas fonctionné, suis ces étapes manuellement.

---

## 📝 ÉTAPE 1 : Ouvrir PowerShell

```powershell
# Ouvrir PowerShell dans le répertoire du projet
cd D:\STIDRAK\Plateforme_Tarl\backend\python-ai-service
```

---

## 📝 ÉTAPE 2 : Activer l'environnement virtuel

```powershell
# Activer venv
venv\Scripts\Activate.ps1

# Tu dois voir (venv) au début de ta ligne
```

**Si erreur "Impossible d'exécuter les scripts" :**
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

---

## 📝 ÉTAPE 3 : Lancer le service

```powershell
python app.py
```

**✅ Tu dois voir :**
```
================================================================================
🚀 DÉMARRAGE DU SERVICE TARL AI CLUSTERING  
================================================================================
📍 Host: 0.0.0.0
🔌 Port: 8000
🔬 Mode: Development
================================================================================
 * Serving Flask app 'app'
 * Debug mode: on
WARNING: This is a development server. Do not use it in a production deployment.
 * Running on all addresses (0.0.0.0)
 * Running on http://127.0.0.1:8000
 * Running on http://[votre-ip]:8000
Press CTRL+C to quit
 * Restarting with stat
```

---

## 📝 ÉTAPE 4 : Tester (nouveau terminal)

**Ouvre un NOUVEAU PowerShell** (garde le premier ouvert avec le service qui tourne)

```powershell
cd D:\STIDRAK\Plateforme_Tarl\backend\python-ai-service
venv\Scripts\Activate.ps1
python test_service.py
```

**✅ Résultat attendu :**
```
==================================================
🧪 TESTS DU SERVICE TARL AI
==================================================

🔍 Test 1: Health Check
--------------------------------------------------
Status Code: 200
Response: {
  "status": "healthy",
  "service": "TARL AI Clustering Service",
  "version": "1.0.0",
  "timestamp": "..."
}
✅ Health check OK

🔍 Test 2: K-Means Clustering
--------------------------------------------------
Status Code: 200
Labels: [0, 1, 2, 0, 1, 2, 0, 1, 2, 0]
Silhouette Score: 0.456
Davies-Bouldin Index: 0.823
Iterations: 7
Cluster Stats: 3 clusters
  - Cluster 0: 3 élèves, score moyen=65.2
  - Cluster 1: 4 élèves, score moyen=58.7
  - Cluster 2: 3 élèves, score moyen=73.5
✅ K-Means clustering OK

🔍 Test 3: Méthode du Coude
--------------------------------------------------
Status Code: 200
K values tested: [2, 3, 4, 5, 6]
Inertias: ['234.5', '145.2', '98.7', '76.3', '65.1']
Silhouette scores: ['0.450', '0.680', '0.720', '0.690', '0.650']
✅ Méthode du coude OK

==================================================
✅ TOUS LES TESTS SONT PASSÉS
==================================================
```

---

## 📝 ÉTAPE 5 : Test manuel avec curl

**Alternative si test_service.py ne fonctionne pas :**

### Test 1 : Health Check
```powershell
curl http://localhost:8000/health
```

### Test 2 : K-Means (avec données factices)
```powershell
$body = @'
{
  "features": [
    [80.0, 10.0, 20.0, 15.0, 25.0, 10.0, 45.0, 2.0, 0, 0.0, 0.5, 1.0],
    [60.0, 30.0, 40.0, 35.0, 50.0, 20.0, 60.0, 1.0, 2, 10.0, 0.8, 0.0],
    [85.0, 5.0, 10.0, 8.0, 12.0, 7.0, 35.0, 3.0, 0, 0.0, 0.3, 2.0]
  ],
  "n_clusters": 3
}
'@

curl -X POST http://localhost:8000/api/ml/cluster/kmeans `
  -H "Content-Type: application/json" `
  -d $body
```

---

## 🐛 DÉPANNAGE

### Erreur : "ModuleNotFoundError: No module named 'flask'"

**Solution :**
```powershell
# Vérifier que venv est activé (tu dois voir (venv))
venv\Scripts\Activate.ps1

# Réinstaller
pip install -r requirements.txt
```

---

### Erreur : Port 8000 déjà utilisé

**Solution :**
```powershell
# Trouver le processus qui utilise le port
netstat -ano | findstr :8000

# Tuer le processus (remplace PID par le numéro)
taskkill /PID 12345 /F
```

---

### Erreur : "Cannot import name 'KMeansClusteringService'"

**Solution :**
```powershell
# Vérifier la structure
ls services\

# Doit afficher:
# __init__.py
# kmeans_service.py

# Si manquant, le fichier n'a pas été créé correctement
```

---

### Le service démarre mais répond pas

**Solution :**
```powershell
# Vérifier que le service écoute
netstat -an | findstr 8000

# Doit afficher: TCP    0.0.0.0:8000    LISTENING

# Tester localhost au lieu de 127.0.0.1
curl http://127.0.0.1:8000/health
```

---

## ✅ SI TOUT FONCTIONNE

Tu peux maintenant dire :

✅ **Service Python fonctionnel sur http://localhost:8000**  
✅ **3 endpoints testés et validés**  
✅ **K-Means opérationnel avec données factices**

---

## ⏭️ PROCHAINES ÉTAPES

1. ✅ Service Python testé
2. 🔄 **Prochaine étape : Dockeriser**
3. 🔄 Ajouter au docker-compose.yml
4. 🔄 Tester depuis Spring Boot

---

## 💡 ASTUCES

### Garder le service qui tourne

Pour travailler sans bloquer le terminal :

**Option 1 : Ouvrir 2 terminaux**
- Terminal 1 : `python app.py` (laisse tourner)
- Terminal 2 : tests et commandes

**Option 2 : Utiliser `start`**
```powershell
start cmd /k "venv\Scripts\activate && python app.py"
```

---

**Questions ?** Consulte `README.md` ou `QUICK_START.md`

