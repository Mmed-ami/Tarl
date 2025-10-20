# 🚀 GUIDE DE DÉMARRAGE RAPIDE - SERVICE PYTHON AI

## ⏱️ Temps estimé : 10 minutes

---

## ✅ ÉTAPE 1 : Vérifier Python (1 min)

```bash
python --version
# Doit afficher Python 3.10 ou supérieur
```

Si Python n'est pas installé : [Télécharger Python](https://www.python.org/downloads/)

---

## ✅ ÉTAPE 2 : Créer l'environnement virtuel (2 min)

```bash
# Se placer dans le répertoire
cd backend/python-ai-service

# Créer l'environnement virtuel
python -m venv venv

# Activer l'environnement
# Windows (PowerShell) :
venv\Scripts\Activate.ps1

# Windows (CMD) :
venv\Scripts\activate.bat

# Linux/Mac :
source venv/bin/activate
```

✅ **Vous devez voir `(venv)` au début de votre ligne de commande**

---

## ✅ ÉTAPE 3 : Installer les dépendances (3-4 min)

```bash
# Mettre à jour pip
python -m pip install --upgrade pip

# Installer les dépendances
pip install -r requirements.txt
```

⏳ **Patience : scikit-learn peut prendre 1-2 minutes**

---

## ✅ ÉTAPE 4 : Lancer le service (1 min)

```bash
python app.py
```

✅ **Vous devez voir :**
```
================================================================================
🚀 DÉMARRAGE DU SERVICE TARL AI CLUSTERING
================================================================================
📍 Host: 0.0.0.0
🔌 Port: 8000
🔬 Mode: Development
================================================================================
 * Running on http://0.0.0.0:8000
```

🎉 **Le service est lancé !**

---

## ✅ ÉTAPE 5 : Tester le service (2 min)

### Test 1 : Health Check

Ouvrir un **NOUVEAU terminal** et tester :

```bash
# Windows (PowerShell)
curl http://localhost:8000/health

# Ou ouvrir dans le navigateur :
# http://localhost:8000/health
```

✅ **Réponse attendue :**
```json
{
  "status": "healthy",
  "service": "TARL AI Clustering Service",
  "version": "1.0.0"
}
```

### Test 2 : Script de test complet

```bash
# Dans le répertoire python-ai-service avec venv activé
python test_service.py
```

✅ **Vous devez voir :**
```
🧪 TESTS DU SERVICE TARL AI
==================================================
🔍 Test 1: Health Check
--------------------------------------------------
✅ Health check OK

🔍 Test 2: K-Means Clustering
--------------------------------------------------
✅ K-Means clustering OK

🔍 Test 3: Méthode du Coude
--------------------------------------------------
✅ Méthode du coude OK

==================================================
✅ TOUS LES TESTS SONT PASSÉS
==================================================
```

---

## ✅ ÉTAPE 6 : Test depuis le service Java (optionnel)

Si ton service Spring Boot tourne, tu peux maintenant tester l'appel Java → Python.

Le service Java devrait pouvoir appeler :
```
http://localhost:8000/api/ml/cluster/kmeans
```

---

## 🐛 Dépannage

### Problème 1 : `python: command not found`

**Solution :** Utilise `python3` au lieu de `python`

```bash
python3 -m venv venv
python3 app.py
```

---

### Problème 2 : Port 8000 déjà utilisé

**Solution :** Arrête l'autre service ou change le port

```bash
# Modifier dans app.py :
app.run(host='0.0.0.0', port=8001)  # Utiliser 8001
```

---

### Problème 3 : Erreur d'installation scikit-learn

**Windows :** Installer Visual C++ Build Tools

**Linux :** 
```bash
sudo apt-get install python3-dev build-essential
```

---

### Problème 4 : `ModuleNotFoundError: No module named 'flask'`

**Solution :** Vérifier que venv est activé

```bash
# Tu dois voir (venv) dans le terminal
# Réactiver :
venv\Scripts\activate  # Windows
source venv/bin/activate  # Linux/Mac
```

---

## 📝 Commandes utiles

```bash
# Arrêter le service : Ctrl+C

# Désactiver l'environnement virtuel
deactivate

# Réactiver l'environnement
venv\Scripts\activate  # Windows
source venv/bin/activate  # Linux/Mac

# Voir les packages installés
pip list

# Réinstaller toutes les dépendances
pip install -r requirements.txt --force-reinstall
```

---

## 🎯 PROCHAINES ÉTAPES

✅ Service Python créé et testé  
➡️ **Prochaine étape : Dockeriser le service**

Voir le fichier `README.md` pour plus de détails.

---

**Besoin d'aide ?** Consulte les logs dans le terminal où tourne `app.py`

