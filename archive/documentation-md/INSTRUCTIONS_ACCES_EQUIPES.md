# 🎯 Instructions d'Accès aux Équipes Pédagogiques

**Date**: 11 Octobre 2025  
**Statut**: ✅ Déployé et Vérifié

---

## ⚠️ TRÈS IMPORTANT - À FAIRE EN PREMIER

### 1. Vider le Cache du Navigateur (OBLIGATOIRE)

**Windows**:
```
Ctrl + Shift + Delete
Puis sélectionnez "Images et fichiers en cache"
OU simplement
Ctrl + F5
```

**OU** ouvrez une **fenêtre de navigation privée** (Ctrl+Shift+N)

---

## 🔍 Accès aux Équipes - Deux Méthodes

### Méthode 1: Via le Dashboard Admin (NOUVEAU BOUTON)

1. **Connectez-vous** en tant qu'admin:
   - URL: http://localhost:3001
   - Email: `elbouhaliadmin@tarl.ma`
   - Password: `123456`

2. **Sur le Dashboard**, cherchez la section **"Actions Rapides"**

3. **Vous devez voir 6 boutons**:
   ```
   [🔵 Gestion Système]  [🟢 Analytics]  [🟠 Utilisateurs]
   
   [🟣 Tests]  [🔷 Gestion Classes]  [🩷 Équipes Pédagogiques]
                                          👆 CLIQUEZ ICI
   ```

4. **Cliquez sur le bouton rose "Équipes Pédagogiques"**

5. Vous serez redirigé vers: `http://localhost:3001/admin-management`

---

### Méthode 2: URL Directe (PLUS RAPIDE)

1. **Connectez-vous** en tant qu'admin (si pas déjà fait)

2. **Allez directement à l'URL**:
   ```
   http://localhost:3001/admin-management
   ```

3. **Vous verrez 3 onglets**:
   ```
   👤 Liste des Administrateurs  |  🔐 Rôles Prédéfinis  |  🎓 Équipes Pédagogiques
                                                                👆 CLIQUEZ ICI
   ```

4. **Cliquez sur l'onglet "🎓 Équipes Pédagogiques"**

---

## 👀 Ce que Vous Devez Voir

### Sur la page `/admin-management`

```
┌─────────────────────────────────────────────────────────┐
│  Gestion des Administrateurs                            │
│  [🔄 Actualiser]  [Déconnexion]                         │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  👤 Liste des Administrateurs  |  🔐 Rôles Prédéfinis  |  🎓 Équipes Pédagogiques
│  ───────────────────────────                            │
│                                    👆 SI VOUS VOYEZ CET ONGLET, C'EST BON !
│                                                         │
└─────────────────────────────────────────────────────────┘
```

### Après avoir cliqué sur "Équipes Pédagogiques"

Vous verrez **6 grandes cartes** comme ceci:

```
┌────────────────────────────────────┐  ┌────────────────────────────────────┐
│  Équipe CE1                        │  │  Équipe CE2                        │
│  Année scolaire: 2024-2025         │  │  Année scolaire: 2024-2025         │
├────────────────────────────────────┤  ├────────────────────────────────────┤
│  Responsable de 5 classes          │  │  Responsable de 4 classes          │
│  (1APG-1, 1APG-2, 1APG-3, ...)     │  │  (2APG-1, 2APG-2, ...)             │
│  avec un total de 140 élèves       │  │  avec un total de 140 élèves       │
├────────────────────────────────────┤  ├────────────────────────────────────┤
│  ┌──────┐  ┌──────┐  ┌──────┐    │  │  ┌──────┐  ┌──────┐  ┌──────┐    │
│  │ 📐   │  │ 📖   │  │ 📝   │    │  │  │ 📐   │  │ 📖   │  │ 📝   │    │
│  │Maths │  │Franç.│  │Arabe │    │  │  │Maths │  │Franç.│  │Arabe │    │
│  │      │  │      │  │      │    │  │  │      │  │      │  │      │    │
│  │Rachid│  │Loubna│  │Hanane│    │  │  │Lamia │  │Azzed.│  │Imane │    │
│  │Elhami│  │Alaoui│  │ Tazi │    │  │  │Berr. │  │Fassi │  │Cherk.│    │
│  │📧    │  │📧    │  │📧    │    │  │  │📧    │  │📧    │  │📧    │    │
│  └──────┘  └──────┘  └──────┘    │  │  └──────┘  └──────┘  └──────┘    │
│                                    │  │                                    │
│        [Modifier]                  │  │        [Modifier]                  │
└────────────────────────────────────┘  └────────────────────────────────────┘

... (+ 4 autres cartes pour CE3, CE4, CE5, CE6)
```

---

## 🆘 Si Vous Ne Voyez PAS l'Onglet "Équipes Pédagogiques"

### Solution 1: Vider le Cache (90% des cas)

**Option A - Raccourci clavier**:
```
Ctrl + F5
```

**Option B - Vider tout le cache**:
1. Appuyez sur `Ctrl + Shift + Delete`
2. Sélectionnez "Images et fichiers en cache"
3. Cliquez sur "Effacer les données"
4. Rechargez la page

**Option C - Mode Incognito**:
1. Ouvrez une fenêtre privée: `Ctrl + Shift + N`
2. Allez sur http://localhost:3001
3. Connectez-vous
4. Testez

---

### Solution 2: Vérifier que le Frontend est à Jour

```bash
# Dans PowerShell ou Terminal

# 1. Vérifier que le conteneur tourne
docker ps | Select-String "tarl_frontend"

# 2. Redémarrer le frontend
docker restart tarl_frontend

# 3. Attendre 5 secondes
Start-Sleep -Seconds 5

# 4. Recharger la page dans votre navigateur (Ctrl+F5)
```

---

### Solution 3: Vérifier les Fichiers

```bash
# Vérifier que les nouveaux fichiers sont présents
docker exec tarl_frontend ls -la /usr/share/nginx/html/

# Si vous voyez des fichiers avec la date d'aujourd'hui, c'est bon
```

---

### Solution 4: Reconstruire et Redéployer

Si rien ne fonctionne, exécutez ce script:

```bash
# Dans PowerShell à la racine du projet

# 1. Arrêter le frontend
docker stop tarl_frontend

# 2. Reconstruire
cd frontend
npm run build

# 3. Copier les fichiers
docker cp dist/. tarl_frontend:/usr/share/nginx/html/

# 4. Démarrer
docker start tarl_frontend

# 5. Attendre et tester
Start-Sleep -Seconds 5
```

---

## ✅ Checklist de Vérification

Cochez au fur et à mesure:

- [ ] J'ai vidé le cache de mon navigateur (Ctrl+F5)
- [ ] Je me suis connecté avec `elbouhaliadmin@tarl.ma`
- [ ] J'ai accédé à http://localhost:3001/admin-management
- [ ] Je vois **3 onglets** en haut de la page
- [ ] Le 3ème onglet s'appelle "🎓 Équipes Pédagogiques"
- [ ] J'ai cliqué sur cet onglet
- [ ] Je vois **6 cartes** (CE1 à CE6)
- [ ] Chaque carte affiche **3 enseignants**

---

## 📸 Captures d'Écran de Référence

### Écran 1: Dashboard avec le Bouton Rose

```
┌─────────────────────────────────────────┐
│  Actions Rapides                        │
│  Gestion Système et administration      │
├─────────────────────────────────────────┤
│                                         │
│  ┌──────┐  ┌──────┐  ┌──────┐         │
│  │ 🔵   │  │ 🟢   │  │ 🟠   │         │
│  │System│  │Analy.│  │Users │         │
│  └──────┘  └──────┘  └──────┘         │
│                                         │
│  ┌──────┐  ┌──────┐  ┌──────┐         │
│  │ 🟣   │  │ 🔷   │  │ 🩷   │  ← CE BOUTON !
│  │Tests │  │Class.│  │Équip.│         │
│  └──────┘  └──────┘  └──────┘         │
│                                         │
└─────────────────────────────────────────┘
```

### Écran 2: Page Admin-Management avec 3 Onglets

```
┌─────────────────────────────────────────────────────────┐
│  Gestion des Administrateurs                            │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  👤 Liste des Administrateurs  │  🔐 Rôles Prédéfinis  │  🎓 Équipes Pédagogiques
│  ───────────────────────────────────────────────────────────────────────────────
│                                                         │
│  [Contenu de l'onglet sélectionné]                     │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

---

## 🔗 URLs de Test

### Admin
- **Dashboard**: http://localhost:3001/dashboard
- **Gestion**: http://localhost:3001/admin-management
- **Direct Équipes**: http://localhost:3001/admin-management (puis cliquer sur l'onglet)

### Services Backend
- **API Gateway**: http://localhost:8080
- **Auth Service**: http://localhost:8081
- **Teams API**: http://localhost:8081/api/teams

---

## 💡 Astuces

### Astuce 1: Utilisez les Outils de Développement
```
F12 → Console
```
Si vous voyez des erreurs en rouge, partagez-les.

### Astuce 2: Vérifiez la Console Réseau
```
F12 → Réseau (Network) → Rechargez la page
```
Vérifiez que les fichiers `.js` et `.css` se chargent avec le code 200.

### Astuce 3: Testez en Navigation Privée
C'est le moyen le plus sûr d'éviter les problèmes de cache.

---

## 📞 Besoin d'Aide ?

Si après avoir suivi TOUTES ces étapes vous ne voyez toujours pas l'onglet:

1. **Vérifiez les logs**:
   ```bash
   docker logs tarl_frontend --tail 50
   ```

2. **Vérifiez que tous les services tournent**:
   ```bash
   docker-compose ps
   ```

3. **Partagez ce que vous voyez**:
   - Une capture d'écran de la page
   - Les erreurs dans la console (F12)
   - Les logs du conteneur

---

**🎯 L'onglet "Équipes Pédagogiques" est DÉFINITIVEMENT présent dans le code !**

**Il vous suffit juste de vider le cache (Ctrl+F5) pour le voir.**

---

**Bonne chance ! 🚀**

