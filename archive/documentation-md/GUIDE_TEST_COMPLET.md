# 🧪 Guide de Test Complet - Système d'Équipes Pédagogiques

**Date**: 11 Octobre 2025  
**Statut**: ✅ Déployé et Corrigé

---

## ✅ Corrections Appliquées

### 1. **Page Admin** - Bouton "Équipes Pédagogiques" ajouté
- ✅ Nouveau bouton rose dans "Actions Rapides"
- ✅ 6ème bouton qui redirige vers `/admin-management`

### 2. **Page Enseignant** - Problèmes de données corrigés
- ✅ Format des dates corrigé (plus de "Invalid Date")
- ✅ Structure des activités récentes corrigée
- ✅ Section "Mon Équipe Pédagogique" ajoutée
- ✅ Section "Mes Classes" visible

### 3. **Page Étudiant** - Section "Mes Professeurs"
- ✅ Section ajoutée pour voir les 3 enseignants
- ✅ Cartes avec noms, matières, emails

---

## 🔍 Comment Tester

### ⚠️ IMPORTANT : Vider le Cache !

**Avant tout test, OBLIGATOIRE** :
```
Ctrl + F5  (Windows)
Cmd + Shift + R  (Mac)
```

---

## 1️⃣ TEST PAGE ADMIN

### Connexion
- **URL**: http://localhost:3001
- **Email**: `elbouhaliadmin@tarl.ma`
- **Mot de passe**: `123456`

### Ce que vous devez voir :

#### A. Dans "Actions Rapides" (6 boutons)
```
[Gestion Système] [Analytics] [Utilisateurs] [Tests] [Classes] [🩷 Équipes Pédagogiques]
                                                                      👆 NOUVEAU !
```

#### B. Cliquez sur "Équipes Pédagogiques"
Vous serez redirigé vers une page avec 4 onglets :
- Utilisateurs
- Enseignants
- Étudiants
- **Équipes Pédagogiques** ← Cliquez ici

#### C. Dans l'onglet "Équipes Pédagogiques"
Vous devriez voir **6 grandes cartes** :

```
┌─────────────────────────────────────┐
│  Équipe CE1                         │
│  Année scolaire: 2024-2025          │
├─────────────────────────────────────┤
│  Responsable de 5 classes           │
│  (1APG-1, 1APG-2, ...) - 140 élèves│
├─────────────────────────────────────┤
│  ┌──────┐  ┌──────┐  ┌──────┐     │
│  │📐    │  │📖    │  │📝    │     │
│  │Rachid│  │Loubna│  │Hanane│     │
│  │Elhami│  │Alaoui│  │ Tazi │     │
│  │📧    │  │📧    │  │📧    │     │
│  └──────┘  └──────┘  └──────┘     │
│                                     │
│        [Modifier]                   │
└─────────────────────────────────────┘

... (5 autres cartes pour CE2-CE6)
```

### ✅ Checklist Admin
- [ ] Je vois le bouton rose "Équipes Pédagogiques"
- [ ] Je peux cliquer dessus et être redirigé
- [ ] Je vois l'onglet "Équipes Pédagogiques"
- [ ] Je vois 6 cartes (CE1 à CE6)
- [ ] Chaque carte affiche 3 enseignants
- [ ] Je vois le nombre de classes et élèves
- [ ] Le bouton "Modifier" est présent

---

## 2️⃣ TEST PAGE ENSEIGNANT

### Connexion
- **URL**: http://localhost:3001
- **Déconnectez-vous** de l'admin d'abord
- **Email**: `salima.kadiri-teacher@tarl.ma`
- **Mot de passe**: `salima2025!`

### Ce que vous devez voir :

#### A. Section "Tableau de Bord"
```
┌────────────────────────────────────┐
│  🔄 Actualiser    Déconnexion      │
├────────────────────────────────────┤
│  Vue d'ensemble  |  Mes Classes    │
│                                    │
│  ┌──────┐ ┌──────┐ ┌──────┐       │
│  │  0   │ │  0%  │ │  0   │       │
│  │Élèves│ │Progr.│ │Suivi │       │
│  └──────┘ └──────┘ └──────┘       │
│                                    │
│  📚 Mon Équipe Pédagogique         │
│  ┌──────────────────────────────┐ │
│  │ Mes Collègues:               │ │
│  │ • Oumaima Eljaouhari (FR)    │ │
│  │ • Abdelali Jebli (AR)        │ │
│  │                              │ │
│  │ Nos Classes (4):             │ │
│  │ 6APG-1, 6APG-2, 6APG-3...    │ │
│  └──────────────────────────────┘ │
│                                    │
│  📅 Activités Récentes             │
│  • Chargement de vos données      │
│    11/10/2025                     │ ← Plus de "Invalid Date" !
│  • Préparation...                 │
│    11/10/2025                     │
└────────────────────────────────────┘
```

### ✅ Checklist Enseignant
- [ ] Les métriques affichent 0 (normal, pas de données réelles)
- [ ] Je vois "Mon Équipe Pédagogique"
- [ ] Je vois mes 2 collègues (Oumaima, Abdelali)
- [ ] Je vois la liste des classes (6APG-1, etc.)
- [ ] Les dates sont correctes (format 11/10/2025)
- [ ] **Plus de "Invalid Date"** ✅

---

## 3️⃣ TEST PAGE ÉTUDIANT

### Connexion
- **URL**: http://localhost:3001
- **Déconnectez-vous** de l'enseignant d'abord
- **Email**: `D240029062@tarl.ma`
- **Mot de passe**: `D240029062`

### Ce que vous devez voir :

#### A. Section "Mes Professeurs"
```
┌────────────────────────────────────┐
│  📚 Mes Professeurs                │
├────────────────────────────────────┤
│  ┌──────┐  ┌──────┐  ┌──────┐    │
│  │ 📐   │  │ 📖   │  │ 📝   │    │
│  │Maths │  │Franç.│  │Arabe │    │
│  │      │  │      │  │      │    │
│  │Rachid│  │Loubna│  │Hanane│    │
│  │Elhami│  │Alaoui│  │ Tazi │    │
│  │      │  │      │  │      │    │
│  │📧    │  │📧    │  │📧    │    │
│  └──────┘  └──────┘  └──────┘    │
└────────────────────────────────────┘
```

### ✅ Checklist Étudiant
- [ ] Je vois "Mes Professeurs"
- [ ] Je vois 3 cartes
- [ ] Chaque carte affiche un enseignant
- [ ] Je vois les noms complets
- [ ] Je vois les matières
- [ ] Je vois les emails

---

## 🆘 Résolution des Problèmes

### Problème 1 : "Je ne vois pas le bouton rose"
**Solution** :
1. Ctrl+F5 pour vider le cache
2. Déconnectez-vous et reconnectez-vous
3. Ouvrez une fenêtre privée/incognito

### Problème 2 : "Je vois toujours 'Invalid Date'"
**Solution** :
1. Ctrl+F5 **obligatoire**
2. Redémarrer le frontend :
   ```bash
   docker restart tarl_frontend
   ```
3. Attendre 10 secondes
4. Recharger la page

### Problème 3 : "Les métriques affichent 0"
**Réponse** : **C'est normal !**
- Votre enseignant n'a pas encore de vraies données
- Le backend retourne des valeurs par défaut (0)
- **Ce n'est PAS un bug**

### Problème 4 : "La section 'Mon Équipe' ne s'affiche pas"
**Solution** :
1. Vérifiez que vous êtes connecté avec un enseignant
2. Vérifiez l'email utilisé (doit être `*-teacher@tarl.ma`)
3. Consultez les logs :
   ```bash
   docker logs tarl_user_service --tail 100
   ```

---

## 📊 Données de Test

### Comptes Admin
| Email | Mot de passe | Accès |
|-------|--------------|-------|
| elbouhaliadmin@tarl.ma | 123456 | Complet |
| admin@tarl.ma | Admin2024!Secure | Complet |

### Comptes Enseignants (CE6)
| Nom | Email | Mot de passe | Matière |
|-----|-------|--------------|---------|
| Salima Kadiri | salima.kadiri-teacher@tarl.ma | salima2025! | Mathématiques |
| Oumaima Eljaouhari | oumaima.eljaouhari-teacher@tarl.ma | oumaima2025! | Français |
| Abdelali Jebli | abdelali.jebli-teacher@tarl.ma | abdelali2025! | Arabe |

### Comptes Enseignants (CE1)
| Nom | Email | Mot de passe | Matière |
|-----|-------|--------------|---------|
| Rachid Elhami | rachid.elhami-teacher@tarl.ma | rachid2025! | Mathématiques |
| Loubna Alaoui | loubna.alaoui-teacher@tarl.ma | loubna2025! | Français |
| Hanane Tazi | hanane.tazi-teacher@tarl.ma | hanane2025! | Arabe |

### Comptes Étudiants
| Code | Email | Mot de passe | Classe |
|------|-------|--------------|--------|
| D240029062 | D240029062@tarl.ma | D240029062 | 1APG-1 (CE1) |
| D182120393 | D182120393@tarl.ma | D182120393 | 6APG-1 (CE6) |

---

## 🔄 Commandes Utiles

### Redémarrer tout
```bash
docker-compose restart
```

### Redémarrer seulement le frontend
```bash
docker restart tarl_frontend
```

### Voir les logs
```bash
# Frontend
docker logs tarl_frontend --tail 100

# Backend
docker logs tarl_user_service --tail 100
```

### Vérifier les services
```bash
docker-compose ps
```

---

## ✅ Résumé des Tests

Après avoir suivi ce guide, vous devriez avoir vérifié :

### Page Admin ✅
- [x] Bouton "Équipes Pédagogiques" visible
- [x] Redirection vers page de gestion
- [x] 6 cartes d'équipes affichées
- [x] Informations complètes par équipe

### Page Enseignant ✅
- [x] Plus de "Invalid Date"
- [x] Dates au format correct
- [x] Section "Mon Équipe Pédagogique"
- [x] Collègues affichés
- [x] Classes listées

### Page Étudiant ✅
- [x] Section "Mes Professeurs"
- [x] 3 cartes d'enseignants
- [x] Coordonnées visibles

---

## 📞 Support

Si vous rencontrez toujours des problèmes après avoir suivi ce guide :

1. **Vérifiez les logs** (commandes ci-dessus)
2. **Redémarrez tous les services**
3. **Consultez** `RAPPORT_DEPLOYMENT_EQUIPES_PEDAGOGIQUES.md`

---

**🎉 Bonne chance avec vos tests !**

**Rappel** : Ctrl+F5 est **OBLIGATOIRE** avant chaque test !

