# 📊 GUIDE DU TABLEAU DE BORD ENSEIGNANT - TEST CE6 MATHS

**Date : 8 octobre 2025**  
**Pour : Enseignants de CE6**

---

## 🎯 QU'EST-CE QUE C'EST ?

Le **Tableau de Bord Enseignant** vous permet de suivre les résultats de vos élèves au test de positionnement CE6 Mathématiques.

---

## 🚀 ACCÉDER AU TABLEAU DE BORD

### Méthode 1 : Via le menu enseignant
1. Se connecter en tant qu'enseignant
2. Aller dans "Tableau de bord enseignant"
3. Cliquer sur "Résultats CE6 Maths"

### Méthode 2 : Accès direct
```
http://localhost:3000/teacher/ce6-math-dashboard
```

---

## 📊 VUE D'ENSEMBLE

Le tableau de bord affiche :

### 1️⃣ Statistiques Globales (en haut)

```
┌─────────────┬─────────────┬─────────────┬─────────────┐
│ 👥 ÉLÈVES   │ 📊 MOYENNE  │ 🏆 TAUX     │ ✅ RÉUSSITE │
│   TESTÉS    │   / 20      │  MOYEN      │    RATE     │
├─────────────┼─────────────┼─────────────┼─────────────┤
│     25      │    12.5     │    62.5%    │     68%     │
└─────────────┴─────────────┴─────────────┴─────────────┘
```

- **Élèves testés** : Nombre total d'élèves ayant passé le test
- **Moyenne / 20** : Score moyen de la classe
- **Taux moyen** : Pourcentage moyen de réussite
- **Taux de réussite** : % d'élèves ayant obtenu ≥ 60%

### 2️⃣ Répartition par Niveau TARL

Graphique montrant combien d'élèves dans chaque niveau :
- 🔴 **Débutant** (0-5 points)
- 🟠 **Intermédiaire** (6-10 points)
- 🔵 **Avancé** (11-15 points)
- 🟢 **Excellent** (16-20 points)

### 3️⃣ Scores Moyens par Axe

Graphique des performances par compétence :
- **Numération** (max 4 points)
- **Calculs** (max 6 points)
- **Mesures** (max 5 points)
- **Géométrie** (max 2 points)
- **Données** (max 4 points)
- **Problèmes** (max 11 points)

### 4️⃣ Liste Détaillée des Élèves

Tableau avec toutes les informations :
- Nom de l'élève
- Classe
- Score / 20
- Niveau TARL
- Nombre de réponses correctes
- Temps passé
- Date du test
- Bouton "Détails"

---

## 🔍 FILTRES ET RECHERCHE

### Barre de recherche 🔎
Tapez le nom d'un élève ou une classe pour filtrer rapidement.

**Exemple :**
```
Rechercher : "Ahmed"  → Affiche tous les Ahmed
Rechercher : "CE6-A"  → Affiche tous les élèves de la classe CE6-A
```

### Filtre par niveau TARL 🎯
Sélectionnez un niveau spécifique :
- Tous les niveaux (par défaut)
- 🟢 Excellent
- 🔵 Avancé
- 🟠 Intermédiaire
- 🔴 Débutant

**Utilisation :**
- Voir uniquement les élèves en difficulté → Sélectionner "Débutant"
- Voir les meilleurs élèves → Sélectionner "Excellent"

### Tri 📑
Organisez les résultats par :
- **Date** (du plus récent au plus ancien)
- **Score** (du meilleur au moins bon)
- **Nom** (ordre alphabétique)
- **Classe** (par ordre de classe)

---

## 📥 EXPORTER LES RÉSULTATS

### Bouton "Exporter CSV" ⬇️

Cliquez sur le bouton vert en haut à droite pour télécharger un fichier Excel/CSV contenant :

**Colonnes exportées :**
1. Nom de l'élève
2. Classe
3. Score / 20
4. Pourcentage
5. Niveau TARL
6. Réponses correctes
7. Temps passé (en minutes)
8. Date du test

**Format du fichier :**
```
resultats_ce6_maths_2025-10-08.csv
```

**Utilisation :**
- Ouvrir avec Excel, Google Sheets, ou LibreOffice
- Créer vos propres graphiques
- Imprimer pour réunions parents/administration
- Archiver les résultats

---

## 👁️ VOIR LES DÉTAILS D'UN ÉLÈVE

### Cliquer sur "Détails"

Pour chaque élève, cliquez sur le bouton "Détails" pour voir :
- Les 20 questions du test
- Les réponses données par l'élève
- Les réponses correctes
- Le temps passé sur chaque question
- Les points obtenus par axe de compétence
- Recommandations personnalisées

---

## 📈 INTERPRÉTER LES RÉSULTATS

### Moyenne de Classe

| Moyenne | Interprétation |
|---------|----------------|
| **15-20** | 🟢 Excellente classe, bien homogène |
| **11-14** | 🔵 Bonne classe, quelques difficultés |
| **7-10** | 🟠 Classe hétérogène, beaucoup de remédiation |
| **0-6** | 🔴 Classe en difficulté, renforcement urgent |

### Répartition TARL

**Idéal :**
- 🟢 Excellent : 20-30%
- 🔵 Avancé : 30-40%
- 🟠 Intermédiaire : 20-30%
- 🔴 Débutant : 10-20%

**Si trop de Débutants (>30%) :**
- Revoir les bases dès le début d'année
- Faire plus de manipulations concrètes
- Groupes de soutien

**Si trop d'Excellents (>50%) :**
- Proposer des défis plus complexes
- Enrichissement du programme
- Tutorat entre pairs

### Scores par Axe

**Axes faibles** (moyenne < 50%) :
- Identifier le problème commun
- Séances de remédiation ciblées
- Utiliser du matériel adapté

**Axes forts** (moyenne > 75%) :
- Continuer sur cette lancée
- Complexifier progressivement

---

## 🎯 ACTIONS RECOMMANDÉES

### 1. Constitution des Groupes de Niveau

**Après avoir vu les résultats :**

#### Groupe Débutant 🔴
- **Objectif** : Renforcer les bases
- **Activités** :
  - Manipulations concrètes (cubes, jetons)
  - Jeux mathématiques simples
  - Révision de la numération
  - Calcul mental quotidien
- **Fréquence** : Tous les jours, 30 min

#### Groupe Intermédiaire 🟠
- **Objectif** : Consolider les acquis
- **Activités** :
  - Exercices d'application
  - Problèmes du quotidien
  - Travail en petits groupes
  - Conversions d'unités
- **Fréquence** : 3-4 fois/semaine, 30 min

#### Groupe Avancé 🔵
- **Objectif** : Approfondir et enrichir
- **Activités** :
  - Problèmes complexes
  - Défis mathématiques
  - Projets interdisciplinaires
  - Recherches mathématiques
- **Fréquence** : 2-3 fois/semaine, 45 min

#### Groupe Excellent 🟢
- **Objectif** : Enrichissement
- **Activités** :
  - Olympiades de maths
  - Tutorat des autres élèves
  - Problèmes ouverts
  - Initiation niveau supérieur
- **Fréquence** : 1-2 fois/semaine, 45 min

### 2. Remédiation Ciblée

**Utiliser les scores par axe pour :**
- Identifier les axes faibles de chaque élève
- Préparer des fiches d'exercices ciblées
- Programmer des séances spécifiques

**Exemple :**
```
Élève : Ahmed El Amrani
Axe faible : Données (2/4)
→ Séances de lecture de tableaux et graphiques
→ Exercices de calcul de moyennes
→ Problèmes avec données à extraire
```

### 3. Communication avec les Parents

**Utiliser l'export CSV pour :**
- Préparer des bulletins personnalisés
- Réunions parents-enseignants
- Justifier les groupes de niveau
- Montrer l'évolution (si retest)

---

## 📊 EXEMPLES D'UTILISATION

### Exemple 1 : Trouver les élèves en difficulté

1. Sélectionner le filtre "🔴 Débutant"
2. Noter les noms
3. Préparer un plan de remédiation personnalisé

### Exemple 2 : Analyser une classe

1. Filtrer par "Classe : CE6-A"
2. Observer la moyenne de classe
3. Regarder la répartition TARL
4. Identifier les axes faibles
5. Programmer des séances ciblées

### Exemple 3 : Préparer une réunion

1. Cliquer sur "Exporter CSV"
2. Ouvrir dans Excel
3. Créer des graphiques
4. Imprimer pour la réunion

### Exemple 4 : Suivi individuel

1. Rechercher l'élève : "Fatima Bennani"
2. Cliquer sur "Détails"
3. Voir question par question
4. Identifier les erreurs récurrentes
5. Préparer des exercices ciblés

---

## 🔄 MISE À JOUR DES RÉSULTATS

Les résultats sont mis à jour automatiquement chaque fois qu'un élève termine le test.

**Pour actualiser la page :**
- Appuyer sur F5
- Ou cliquer sur le logo pour revenir à la page

---

## ❓ FAQ - QUESTIONS FRÉQUENTES

### Q1 : Je ne vois aucun résultat
**R :** Vérifiez que des élèves ont bien passé le test. Si aucun résultat, la page affichera "Aucun résultat trouvé".

### Q2 : Les scores semblent incorrects
**R :** Le barème est : 33 points bruts → ramenés à 20. C'est normal si les scores sont décimaux (ex: 17.5/20).

### Q3 : Comment voir les réponses détaillées ?
**R :** Cliquez sur le bouton "Détails" dans la dernière colonne du tableau.

### Q4 : Puis-je supprimer un résultat ?
**R :** Pour l'instant, non. Contactez l'administrateur si besoin.

### Q5 : Le CSV ne s'ouvre pas bien
**R :** Ouvrir avec Excel → Données → Depuis un fichier texte → Sélectionner "UTF-8" comme encodage.

### Q6 : Peut-on refaire le test ?
**R :** Oui, un élève peut repasser le test. Les deux résultats seront conservés.

### Q7 : Comment comparer deux classes ?
**R :** Filtrer par classe l'une après l'autre et noter les moyennes pour comparaison.

---

## 💡 ASTUCES

### Astuce 1 : Imprimer un rapport
```
1. Exporter en CSV
2. Ouvrir dans Excel
3. Formater joliment
4. Imprimer
```

### Astuce 2 : Suivre la progression
```
Faire passer le test :
- En début d'année (septembre)
- En milieu d'année (janvier)
- En fin d'année (juin)

→ Comparer les 3 résultats !
```

### Astuce 3 : Groupes de niveau flexibles
```
Retester tous les 2 mois
→ Changer les élèves de groupe si progression
```

### Astuce 4 : Partage avec collègues
```
Exporter CSV
→ Partager sur Google Drive
→ Comparer avec autres classes
```

---

## 🎯 RAPPEL DES NIVEAUX TARL

| Score | Niveau | Actions prioritaires |
|-------|--------|---------------------|
| **0-5** | 🔴 **Débutant** | Manipulations concrètes, jeux, bases |
| **6-10** | 🟠 **Intermédiaire** | Exercices réguliers, problèmes simples |
| **11-15** | 🔵 **Avancé** | Approfondissement, défis |
| **16-20** | 🟢 **Excellent** | Enrichissement, olympiades |

---

## 📞 BESOIN D'AIDE ?

- **Support technique** : Contacter l'administrateur
- **Questions pédagogiques** : Salima Bougar (conceptrice du test)
- **Documentation** : Consulter les guides dans le dossier du projet

---

## ✅ CHECKLIST ENSEIGNANT

Après avoir consulté le tableau de bord :

- [ ] J'ai vu la moyenne de ma classe
- [ ] J'ai identifié la répartition TARL
- [ ] J'ai repéré les axes faibles
- [ ] J'ai noté les élèves en difficulté
- [ ] J'ai exporté les résultats (CSV)
- [ ] J'ai constitué mes groupes de niveau
- [ ] J'ai préparé mes séances de remédiation
- [ ] J'ai programmé le suivi individuel
- [ ] J'ai prévu la communication parents

---

**🎓 Bon suivi de vos élèves ! 🎓**

*Guide créé le 8 octobre 2025*  
*Pour la Plateforme TARL Maroc*

