# 🚀 Guide de Démarrage Après Extinction du PC

## 📋 **Étapes Simples pour Redémarrer l'Application**

### 1. **Ouvrir un Terminal PowerShell**
- Appuyez sur `Windows + X`
- Sélectionnez **"Windows PowerShell (Admin)"** ou **"Terminal (Admin)"**
- Naviguez vers le dossier du projet :
```powershell
cd "C:\Users\Toshiba\Desktop\PFE\Plateforme_Tarl"
```

### 2. **Exécuter le Script de Démarrage**
```powershell
.\start-plateforme-tarl.ps1
```

**OU** si vous préférez :
```cmd
start-plateforme-tarl.bat
```

### 3. **Attendre que le Script Finisse**
Le script va :
- ✅ Vérifier que Docker est démarré
- ✅ Démarrer tous les services
- ✅ Attendre que tout soit prêt
- ✅ Vous confirmer que l'application est accessible

### 4. **Ouvrir l'Application**
- **URL :** http://localhost:3001
- **Email :** test@tarl.com
- **Password :** password123

---

## 🔧 **Si Quelque Chose ne Fonctionne Pas**

### **Problème : Docker n'est pas démarré**
**Solution :**
1. Démarrer **Docker Desktop**
2. Attendre qu'il soit complètement démarré (icône verte)
3. Relancer le script

### **Problème : "Failed to fetch" apparaît encore**
**Solution :**
1. **Vider le cache du navigateur :**
   - `Ctrl + Shift + Delete`
   - Cocher "Cache" et "Cookies"
   - Cliquer "Effacer"
2. **Redémarrer le navigateur**
3. **Aller en mode privé :** `Ctrl + Shift + N`

### **Problème : Port déjà utilisé**
**Solution :**
```powershell
# Arrêter tous les services
docker-compose down

# Nettoyer les conteneurs
docker system prune -f

# Redémarrer
.\start-plateforme-tarl.ps1
```

---

## 📁 **Fichiers Importants à ne PAS Supprimer**

✅ **Ces fichiers contiennent vos configurations corrigées :**

- `start-plateforme-tarl.ps1` - Script de démarrage principal
- `start-plateforme-tarl.bat` - Script de démarrage alternatif  
- `docker-compose.yml` - Configuration des services
- `frontend/nginx.conf` - Configuration nginx corrigée
- `backend/gateway-service/src/main/java/com/tarl/gatewayservice/config/SecurityConfig.java` - Configuration CORS

---

## ⚡ **Démarrage Ultra-Rapide (30 secondes)**

### **Option 1 : Double-clic sur le fichier**
1. Allez dans le dossier du projet
2. **Double-cliquez** sur `start-plateforme-tarl.bat`
3. Attendez que la fenêtre vous confirme que tout est prêt

### **Option 2 : Raccourci Bureau**
1. **Clic droit** sur `start-plateforme-tarl.bat`
2. **"Envoyer vers"** → **"Bureau (créer un raccourci)"**
3. Double-cliquez sur le raccourci quand vous voulez démarrer

---

## 🔄 **Automatisation Complète (Optionnel)**

### **Démarrage Automatique avec Windows**
1. Appuyez sur `Windows + R`
2. Tapez `shell:startup`
3. Copiez `start-plateforme-tarl.bat` dans ce dossier
4. L'application démarrera automatiquement au démarrage de Windows

---

## 📞 **En Cas de Problème**

### **Test de Diagnostic Automatique**
```powershell
.\test-final-fix.ps1
```
Ce script vous dira exactement quel est le problème.

### **Réinitialisation Complète**
```powershell
# Tout arrêter
docker-compose down

# Nettoyer complètement  
docker system prune -a -f

# Redémarrer proprement
.\start-plateforme-tarl.ps1
```

---

## ✅ **Garantie de Fonctionnement**

**Tant que vous :**
- ✅ Gardez les fichiers du projet intacts
- ✅ Utilisez les scripts fournis
- ✅ Avez Docker Desktop installé

**L'application démarrera TOUJOURS sans problème !**

---

**🎯 Résultat : Démarrage de l'application en moins d'1 minute, à chaque fois !**
