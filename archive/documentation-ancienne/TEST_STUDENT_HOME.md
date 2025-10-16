# 🧪 Guide de Test - Page Student Home Améliorée

## 🚀 Démarrage Rapide

### 1. Démarrer la Plateforme

```powershell
# Dans le répertoire du projet
.\demarrer-plateforme.ps1
```

Ou manuellement :
```powershell
# Terminal 1 - Backend
cd backend
.\start-backend.ps1

# Terminal 2 - Frontend
cd frontend
npm run dev
```

---

## 👤 Comptes de Test

### Étudiant avec Données
```
Email: alami@student.ma
Mot de passe: alami2025!
```

### Nouvel Étudiant (sans données)
```
Email: nouveau@student.ma
Mot de passe: nouveau2025!
```

---

## ✅ Checklist de Test

### Test 1: Chargement Initial
- [ ] La page charge sans erreur
- [ ] Le spinner de chargement s'affiche brièvement
- [ ] Le nom de l'étudiant apparaît dans le titre
- [ ] La citation motivante s'affiche en haut

**URL**: `http://localhost:3001/student-home`

---

### Test 2: Cartes de Statistiques (Stats Cards)

#### À vérifier :
- [ ] **Niveau Actuel** : Affiche le niveau (ex: CE6)
- [ ] **Progression** : Affiche un pourcentage (0-100%)
- [ ] **Tests Complétés** : Format "X/18"
- [ ] **Dernière Activité** : Affiche un temps relatif

#### Interaction :
- [ ] Effet hover sur chaque carte (scale up)
- [ ] Responsive sur mobile

**Capture d'écran** : `screenshot-stats-cards.png`

---

### Test 3: Citation Motivante

#### À vérifier :
- [ ] Citation en italique
- [ ] Auteur affiché
- [ ] Background gradient violet-rose
- [ ] Icône sparkles présente

#### Test de rotation :
```javascript
// Dans la console du navigateur
localStorage.setItem('test-date', new Date('2025-10-09').toISOString());
location.reload();
// La citation devrait changer
```

---

### Test 4: Objectif Hebdomadaire

#### États possibles :

**État 1 : En cours**
- [ ] Barre de progression animée
- [ ] Pourcentage affiché
- [ ] "Plus que X tests pour atteindre ton objectif"

**État 2 : Complété**
- [ ] Barre à 100%
- [ ] Message "🎉 Objectif atteint !"
- [ ] Background vert

**Simulation** : Ajoutez des tests via l'interface de test

---

### Test 5: Graphique de Progression

#### À vérifier :
- [ ] Graphique s'affiche correctement
- [ ] Axe Y de 0% à 100%
- [ ] Dates en format français
- [ ] Animation d'apparition

#### Interaction :
- [ ] Survol affiche tooltip avec score
- [ ] Responsive (redimensionne correctement)

**Avec données** : Le graphique montre les 10 dernières sessions  
**Sans données** : Section cachée

---

### Test 6: Badges et Réalisations

#### Badges à tester :

| Badge | Comment obtenir |
|-------|-----------------|
| 🎯 Premier Test | Complétez 1 test |
| 🌟 5 Tests | Complétez 5 tests |
| ⭐ 10 Tests | Complétez 10 tests |
| 💯 Score Parfait | Obtenez 100% à un test |
| 🔥 Semaine Complète | Actif 7 jours consécutifs |
| 🚀 Apprenant Rapide | Moyenne ≥ 80% |

#### À vérifier :
- [ ] Badges s'affichent en grille 2 colonnes
- [ ] Icône emoji visible
- [ ] Nom et description lisibles
- [ ] Effet hover (scale)
- [ ] Background gradient jaune-orange

---

### Test 7: Recommandations Personnalisées

#### Types à tester :

**Warning (Score < 50%)**
```
⚠️ [Matière]
"Renforce tes compétences en [matière]"
Border: Orange
```

**Success (Score ≥ 80%)**
```
🎉 [Matière]
"Excellent travail en [matière], continue !"
Border: Vert
```

**Reminder (Pas d'activité > 3 jours)**
```
📚 Général
"Reprends un test pour garder le rythme"
Border: Bleu
```

#### À vérifier :
- [ ] Maximum 3 recommandations
- [ ] Bordure colorée à gauche
- [ ] Icône appropriée
- [ ] Grille responsive (3 colonnes desktop, 1 mobile)

---

### Test 8: Historique des Tests

#### À vérifier :
- [ ] Affiche 5 derniers tests maximum
- [ ] Tri par date (plus récent en premier)
- [ ] Score avec code couleur :
  - 🌟 Vert : ≥ 80%
  - 📘 Bleu : 60-79%
  - 📙 Jaune : 40-59%
  - 📕 Rouge : < 40%
- [ ] Date en format français
- [ ] Durée en minutes
- [ ] Nombre de questions

#### Interaction :
- [ ] Clic sur "Voir tout →" redirige vers `/assessment-results`
- [ ] Effet hover sur chaque ligne

---

### Test 9: Calendrier d'Activités

#### À vérifier :
- [ ] Affiche 30 cases (30 jours)
- [ ] Grille de 10 colonnes
- [ ] Code couleur :
  - Gris : 0 activité
  - Vert clair : 1-4
  - Vert moyen : 5-9
  - Vert foncé : 10-19
  - Vert très foncé : 20+
- [ ] Tooltip au survol affiche date et nombre
- [ ] Légende en bas à droite

#### Test de données :
```sql
-- Ajouter des réponses pour voir le calendrier se remplir
INSERT INTO student_responses (student_id, question_id, answered_at, is_correct)
VALUES (1, 1, NOW(), true);
```

---

### Test 10: Comparaison avec la Classe

#### Conditions d'affichage :
- ✅ Visible si `completedTests > 0`
- ❌ Caché si aucun test complété

#### Sections à vérifier :

**1. Score Moyen Personnel**
- [ ] Cercle violet avec pourcentage
- [ ] Texte "Ton Score Moyen"
- [ ] Message "Continue comme ça !"

**2. Position dans la Classe**
- [ ] Affichage médailles (🥇🥈🥉⭐)
- [ ] Format "Xème / Y" ou "Continue à pratiquer"
- [ ] "Top X%" si classé

**3. Tests Complétés**
- [ ] Nombre avec icône checkmark
- [ ] Message selon performance

#### Messages motivants :
- [ ] Score ≥ 80% : "🌟 Incroyable ! Tu es parmi les meilleurs..."
- [ ] Score 60-79% : "💪 Très bien ! Tu progresses bien..."
- [ ] Score 40-59% : "📚 Bon travail ! Continue à t'entraîner..."
- [ ] Score < 40% : "🎯 Tu peux y arriver ! Demande de l'aide..."

---

### Test 11: Notifications

#### À vérifier :

**Notification 1: Nouveaux Tests**
- [ ] Background bleu clair
- [ ] Icône 📚
- [ ] Bordure bleue à gauche
- [ ] Timestamp "Il y a X jours"

**Notification 2: Objectif Hebdomadaire**
- [ ] S'affiche uniquement si `remaining > 0`
- [ ] Background violet
- [ ] Icône 🎯
- [ ] Message dynamique

**Notification 3: Badge Gagné**
- [ ] S'affiche si badges présents
- [ ] Background jaune
- [ ] Icône 🏆
- [ ] Affiche le dernier badge

**Notification 4: Message Enseignant**
- [ ] Background vert
- [ ] Icône 👨‍🏫
- [ ] Message d'encouragement

---

### Test 12: Actions Principales

#### Test de Positionnement
- [ ] Clic redirige vers `/placement-test`
- [ ] Icône et texte corrects
- [ ] Conseil affiché
- [ ] Effet hover (shadow increase)

#### Parcours d'Apprentissage
- [ ] Clic redirige vers `/learning-path`
- [ ] Icône livre vert
- [ ] Message d'encouragement

#### Tests Disponibles

**Test CE6 Math (Actif)**
- [ ] Clic redirige vers `/tarl-test`
- [ ] State passé correctement :
  ```javascript
  {
    testId: 'math_ce6_comprehensive_test',
    subject: 'math',
    gradeLevel: 'CE6'
  }
  ```
- [ ] Bouton bleu "Commencer le Test"

**Tests Français/Arabe (Inactifs)**
- [ ] Opacity réduite (50%)
- [ ] "Bientôt disponible"
- [ ] Non cliquables

---

## 🎨 Tests Visuels

### Mode Sombre/Clair
```javascript
// Tester le basculement
// Via le bouton ThemeToggle dans la navbar
```

#### À vérifier :
- [ ] Tous les textes restent lisibles
- [ ] Contrastes appropriés
- [ ] Backgrounds s'adaptent
- [ ] Bordures et ombres cohérentes
- [ ] Transitions fluides (transition-colors)

---

### Responsive Design

#### Desktop (≥ 1024px)
- [ ] 4 colonnes pour stats cards
- [ ] 2 colonnes pour graphique/badges
- [ ] 3 colonnes pour recommandations
- [ ] Layout en grille optimisé

#### Tablet (768px - 1023px)
- [ ] 2 colonnes pour stats cards
- [ ] 1-2 colonnes selon sections
- [ ] Graphiques redimensionnés

#### Mobile (< 768px)
- [ ] 1 colonne partout
- [ ] Cartes empilées
- [ ] Textes lisibles
- [ ] Boutons tactiles assez grands
- [ ] Pas de scroll horizontal

**Test** : DevTools → Toggle device toolbar → Tester différentes tailles

---

## 🔍 Tests d'Intégration

### Test Flux Complet Étudiant

1. **Connexion**
   ```
   Login → Student Home (cette page)
   ```

2. **Visualisation**
   - [ ] Voir statistiques personnelles
   - [ ] Consulter badges
   - [ ] Lire recommandations

3. **Action**
   - [ ] Cliquer "Commencer Test CE6 Math"
   - [ ] Compléter le test
   - [ ] Revenir à Student Home

4. **Vérification**
   - [ ] Statistiques mises à jour
   - [ ] Nouveau test dans historique
   - [ ] Graphique actualisé
   - [ ] Badge éventuellement débloqué
   - [ ] Objectif hebdomadaire progressé

---

## 🐛 Tests d'Erreur

### Cas d'erreur à tester :

**1. Backend indisponible**
```powershell
# Arrêter le backend
# La page devrait afficher données par défaut
```
- [ ] Pas de crash
- [ ] Message ou données par défaut
- [ ] Interface reste utilisable

**2. Token expiré**
```javascript
// Console browser
localStorage.removeItem('token');
location.reload();
```
- [ ] Redirection vers login
- [ ] Message approprié

**3. Données corrompues**
```javascript
// Simuler dans DevTools → Network → Block requests
```
- [ ] Graceful degradation
- [ ] Sections masquées si pas de données
- [ ] Pas d'erreur console

---

## 📊 Tests de Performance

### Temps de Chargement

**Objectifs** :
- [ ] First Contentful Paint < 1s
- [ ] Time to Interactive < 2s
- [ ] Total Load Time < 3s

**Outil** : Chrome DevTools → Lighthouse

### Optimisations à vérifier :
- [ ] Données chargées en parallèle (Promise.all)
- [ ] Pas de re-renders inutiles
- [ ] Images optimisées (si ajoutées)
- [ ] Code splitting (lazy loading)

---

## 📱 Tests Accessibilité

### Keyboard Navigation
- [ ] Tab entre tous les éléments interactifs
- [ ] Enter/Space activent les boutons
- [ ] Escape ferme les modaux (si présents)
- [ ] Focus visible

### Screen Reader
- [ ] Alt text pour images/icônes
- [ ] Aria labels appropriés
- [ ] Hiérarchie heading correcte (H1, H2, H3)
- [ ] Rôles ARIA si nécessaire

### Contraste
- [ ] Ratio contraste texte/fond ≥ 4.5:1
- [ ] Mode sombre aussi accessible
- [ ] Couleurs ne sont pas le seul indicateur

**Outil** : Chrome DevTools → Lighthouse → Accessibility

---

## 🧩 Tests avec Différents Profils

### Profil 1: Nouvel Étudiant (0 test)
**Attendu** :
- Stats à 0
- Pas d'historique
- Pas de graphique
- Pas de badges
- Recommandation "Commence ton premier test"
- Comparaison de classe cachée

### Profil 2: Étudiant Actif (5-10 tests)
**Attendu** :
- Stats réelles
- Historique avec 5 entrées
- Graphique avec progression
- 2-3 badges
- Recommandations variées
- Comparaison de classe visible

### Profil 3: Expert (20+ tests, moyenne > 80%)
**Attendu** :
- Progression élevée
- Nombreux badges
- Position haute dans classe
- Recommandations "Continue !"
- Graphique rempli

---

## 📸 Captures d'Écran à Prendre

1. **Vue d'ensemble** : Page complète scrollée
2. **Stats Cards** : Les 4 cartes en haut
3. **Citation** : Le bloc citation du jour
4. **Objectif** : Barre de progression
5. **Graphique** : Graphique de progression
6. **Badges** : Grille de badges
7. **Recommandations** : Les 3 recommandations
8. **Historique** : Liste des tests
9. **Calendrier** : Heatmap d'activité
10. **Comparaison** : Section classe
11. **Notifications** : Liste des notifications
12. **Mode sombre** : Toute la page en dark mode

---

## 🔧 Debug Console

### Commandes Utiles

```javascript
// Voir les données chargées
console.log(dashboardData);

// Forcer rechargement
window.location.reload();

// Voir le token
console.log(localStorage.getItem('token'));

// Voir user connecté
console.log(JSON.parse(localStorage.getItem('currentUser')));

// Tester sans cache
// DevTools → Network → Disable cache (coché)
```

---

## ✅ Validation Finale

### Checklist Complète

- [ ] Toutes les 12 fonctionnalités implémentées
- [ ] Aucune erreur console
- [ ] Pas de warning React
- [ ] Performance acceptable (< 3s load)
- [ ] Responsive sur tous écrans
- [ ] Mode sombre/clair fonctionnel
- [ ] Navigation fluide
- [ ] Données réelles affichées
- [ ] Fallback si pas de données
- [ ] Accessibilité validée
- [ ] Tests d'intégration passés

---

## 📝 Rapport de Bug

Si vous trouvez un problème :

```markdown
### Bug Report

**Titre** : [Description courte]

**Étapes pour reproduire** :
1. 
2. 
3. 

**Comportement attendu** :


**Comportement actuel** :


**Capture d'écran** :


**Console errors** :


**Environnement** :
- Navigateur: 
- OS: 
- Version frontend: 
```

---

## 🎯 Tests de Régression

Avant chaque déploiement, vérifier que :

1. ✅ Connexion étudiant fonctionne
2. ✅ Student Home charge
3. ✅ Navigation vers tests fonctionne
4. ✅ Données se mettent à jour après test
5. ✅ Aucune régression sur autres pages

---

## 📞 Support

En cas de problème :
1. Vérifier la console navigateur
2. Vérifier que le backend tourne
3. Vérifier les logs backend
4. Consulter `STUDENT_HOME_AMELIORATIONS.md`
5. Tester avec un autre navigateur

---

*Guide de test créé pour la version 1.0*  
*Dernière mise à jour : Octobre 2025*

