# ⚡ GUIDE ULTRA-RAPIDE - 2 MINUTES

## 🚨 ERREUR QUE TU AS RENCONTRÉE

```
venv\Scripts\python.exe: The module 'venv' could not be loaded.
```

**Cause :** Tu étais dans `D:\STIDRAK\Plateforme_Tarl` au lieu de `D:\STIDRAK\Plateforme_Tarl\backend\python-ai-service`

---

## ✅ SOLUTION SIMPLE (2 clics)

### **Option 1 : Double-clic sur le script BAT** ⭐ RECOMMANDÉ

1. Ouvre l'explorateur Windows
2. Va dans `D:\STIDRAK\Plateforme_Tarl\backend\python-ai-service`
3. **Double-clique sur `LANCER_SERVICE.bat`**

✅ **C'est tout !** Le service se lance automatiquement.

---

### **Option 2 : PowerShell (3 commandes)**

```powershell
# 1. Va dans le BON répertoire
cd D:\STIDRAK\Plateforme_Tarl\backend\python-ai-service

# 2. Active venv
venv\Scripts\Activate.ps1

# 3. Lance le service
python app.py
```

---

## 🧪 POUR TESTER

### **Option 1 : Script BAT**
Double-clique sur `TESTER_SERVICE.bat`

### **Option 2 : PowerShell**
```powershell
cd D:\STIDRAK\Plateforme_Tarl\backend\python-ai-service
venv\Scripts\python.exe test_service.py
```

---

## ✅ TU SAURAS QUE ÇA MARCHE SI...

Tu vois :
```
================================================================================
🚀 DÉMARRAGE DU SERVICE TARL AI CLUSTERING
================================================================================
 * Running on http://127.0.0.1:8000
```

---

## 🎯 RÉSUMÉ EN 1 LIGNE

**Utilise `LANCER_SERVICE.bat` au lieu de taper des commandes !**

---

## ⚠️ SI ÇA NE MARCHE TOUJOURS PAS

1. Copie-colle le message d'erreur COMPLET
2. Consulte `TEST_MANUEL.md`
3. Vérifie que Python 3.10+ est installé : `python --version`

---

**💡 ASTUCE :** Les fichiers `.bat` sont là pour simplifier ta vie !

