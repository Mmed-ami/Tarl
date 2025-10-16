# PLAN DIRECTEUR DU RAPPORT DE PFE

**Titre** : CONCEPTION ET DÉVELOPPEMENT D'UNE PLATEFORME CLOUD D'ENSEIGNEMENT ADAPTATIF BASÉE SUR LA MÉTHODE TARL ET L'INTELLIGENCE ARTIFICIELLE

**Sous-titre** : Application à l'Enseignement Primaire Marocain (Mathématiques CE1-CE6)

---

## STRUCTURE COMPLÈTE DU RAPPORT

### PAGES PRÉLIMINAIRES (i-x)

✅ **CRÉÉS**
- Page de Garde
- Dédicace (i)
- Remerciements (ii)
- Résumé (iii)
- Abstract (iv)
- Liste des Figures (v-vi)
- Liste des Tableaux (vii)
- Liste des Acronymes (viii)
- Table des Matières (ix-x)

---

### INTRODUCTION GÉNÉRALE (Pages 1-6) ✅ CRÉÉE

**Contenu condensé** :
1. Contexte et Motivation (1 page)
2. Problématique (½ page)
3. Objectifs du Projet (1 page)
4. Démarche Méthodologique (½ page)
5. Structure du Rapport (1 page)
6. Apports et Perspectives (1 page)

**Fichiers** : `INTRODUCTION_GENERALE.md` + `.docx`

---

### CHAPITRE 1 : CONTEXTE GÉNÉRAL ET PROBLÉMATIQUE (Pages 7-18) ✅ CRÉÉ

**Longueur** : 10-12 pages

**Contenu condensé** :
1. Introduction (½ page)
2. Contexte Éducatif et Problématique (3 pages)
   - Système éducatif marocain + Plan LEM
   - Résultats TIMSS (1 tableau)
   - Hétérogénéité des niveaux
3. Présentation du Projet et Cadre d'Accueil (2 pages)
4. Méthode TARL (3-4 pages)
5. Objectifs et Méthodologie (1-2 pages)
6. Conclusion (½ page)

**Figures obligatoires** :
- Figure 1.1 : Résultats TIMSS 2019 Maroc (graphique)
- Figure 1.2 : Distribution des niveaux dans une classe hétérogène (diagramme)
- Figure 1.3 : Les 4 principes TARL (schéma)
- Tableau 1.1 : Synthèse sprints Agile

**Fichiers** : `CHAPITRE_1_CONTEXTE_PROBLEMATIQUE.md` + `.docx`

---

### CHAPITRE 2 : ÉTAT DE L'ART ET ANALYSE THÉORIQUE (Pages 19-34) ⏳ À CRÉER

**Longueur cible** : 15-16 pages

**Contenu condensé** :
1. Introduction (½ page)
2. L'Enseignement Adaptatif et la Personnalisation (3 pages)
   - Fondements théoriques (Vygotsky, Bloom, Tomlinson)
   - Principes et apports pédagogiques
3. Intelligence Artificielle dans l'Éducation (4 pages)
   - Évolution de l'IA en EdTech
   - Techniques d'IA : Clustering, Recommandation, Prédiction
   - Learning Analytics
4. Étude Comparative des Plateformes Existantes (4 pages)
   - Khan Academy, ALEKS, Coursera, Moodle IA
   - Tableau comparatif (forces/limites)
   - Positionnement de notre solution
5. Technologies et Architectures Modernes (3 pages)
   - Stack technique : React, Spring Boot, Python
   - Microservices et Cloud
   - Justification des choix
6. Conclusion (½ page)

**Figures obligatoires** :
- Figure 2.1 : Zone Proximale de Développement (Vygotsky)
- Figure 2.2 : Architecture ITS (Intelligent Tutoring System)
- Figure 2.3 : Cycle des Learning Analytics
- Tableau 2.1 : Comparaison des plateformes éducatives
- Tableau 2.2 : Stack technologique retenue

---

### CHAPITRE 3 : ANALYSE FONCTIONNELLE ET CONCEPTION (Pages 35-58) ⏳ À CRÉER

**Longueur cible** : 22-24 pages

**Contenu condensé** :
1. Introduction (½ page)
2. Analyse des Besoins (3 pages)
   - Acteurs (tableau)
   - Besoins fonctionnels (condensé)
   - Besoins non-fonctionnels (tableau)
3. Spécifications des Modules Fonctionnels (4 pages)
   - Authentification et Gestion des rôles
   - Tests de positionnement TARL
   - Module IA (clustering, recommandation, prédiction)
   - Tableaux de bord
4. Modélisation UML (6 pages)
   - Diagramme de cas d'utilisation global
   - Diagramme de classes (métier)
   - Diagrammes de séquence (2-3 principaux)
   - Diagramme d'activité (processus TARL)
5. Conception Technique (4 pages)
   - Architecture 3-tiers et microservices
   - Architecture du module IA
   - Flux de communication
6. Modèle de Données (3 pages)
   - MCD/MLD PostgreSQL
   - Dictionnaire de données (extrait)
7. Conception des Algorithmes IA (3 pages)
   - K-Means clustering (pseudo-code)
   - Système de recommandation hybride
   - Analyse prédictive
8. Conclusion (½ page)

**Figures obligatoires** :
- Figure 3.1 : Diagramme cas d'utilisation global
- Figure 3.2 : Diagramme de classes (métier)
- Figure 3.3 : Diagramme de séquence - Passage test
- Figure 3.4 : Diagramme de séquence - Formation groupes IA
- Figure 3.5 : Diagramme d'activité - Processus TARL
- Figure 3.6 : Architecture microservices
- Figure 3.7 : Architecture module IA
- Figure 3.8 : Schéma base de données
- Figure 3.9 : Pipeline clustering K-Means
- Tableau 3.1 : Acteurs du système
- Tableau 3.2 : Besoins non-fonctionnels

---

### CHAPITRE 4 : RÉALISATION ET IMPLÉMENTATION (Pages 59-82) ⏳ À CRÉER

**Longueur cible** : 22-24 pages

**Contenu condensé** :
1. Introduction (½ page)
2. Environnement de Développement (2 pages)
   - Outils et IDE
   - Configuration (tableau)
3. Implémentation Backend (6 pages)
   - Architecture en couches
   - Sécurité et authentification JWT
   - API RESTful (exemples de code)
   - Accès aux données (JPA/Hibernate)
4. Implémentation Frontend (5 pages)
   - Organisation React/TypeScript
   - Gestion d'état (Redux)
   - UI/UX Material UI (captures d'écran)
   - Internationalisation (Arabe/Français)
5. Module IA (5 pages)
   - Pipeline de traitement
   - Clustering K-Means (code Python)
   - Recommandation (algorithme)
   - API FastAPI
6. Tests et Validation (3 pages)
   - Tests unitaires/intégration (résultats)
   - Validation IA (métriques)
   - Tests utilisateurs (retours)
7. Déploiement Cloud (2 pages)
   - Docker/Docker Compose
   - CI/CD
8. Bilan et Perspectives (2 pages)
   - Objectifs atteints
   - Difficultés rencontrées
   - Évolutions futures
9. Conclusion (½ page)

**Figures obligatoires** :
- Figure 4.1 : Capture - Interface connexion
- Figure 4.2 : Capture - Dashboard élève
- Figure 4.3 : Capture - Dashboard enseignant
- Figure 4.4 : Capture - Groupes TARL
- Figure 4.5 : Visualisation clusters K-Means
- Figure 4.6 : Graphique progression élève
- Figure 4.7 : Architecture déploiement cloud
- Figure 4.8 : Pipeline CI/CD
- Tableau 4.1 : Environnement développement
- Tableau 4.2 : Résultats tests
- Tableau 4.3 : Métriques IA
- Tableau 4.4 : Résultats phase pilote

---

### CONCLUSION GÉNÉRALE (Pages 83-88) ⏳ À CRÉER

**Longueur cible** : 5-6 pages

**Contenu** :
1. Bilan Global du Projet (1-2 pages)
   - Rappel du contexte et problématique
   - Synthèse des réalisations
2. Apports du Projet (2 pages)
   - Apports pédagogiques
   - Apports techniques
   - Apports scientifiques (IA)
   - Apports personnels
3. Limites et Pistes d'Amélioration (1 page)
   - Limites actuelles
   - Améliorations possibles
4. Perspectives d'Évolution (1 page)
   - Extension aux langues
   - Deep Learning
   - Déploiement national
5. Réflexions Finales (½ page)

---

### BIBLIOGRAPHIE (Pages 89-92) ⏳ À CRÉER

**Contenu** :
- Ouvrages (5-8 références)
- Articles scientifiques (10-15 références)
- Rapports officiels (3-5 références)
- Sites web et documentation technique (5-8 références)

**Format** : IEEE ou APA

---

### ANNEXES (Pages 93-110) ⏳ À CRÉER

**Annexe A** : Guide d'utilisation enseignant (3-4 pages)
**Annexe B** : Guide d'utilisation élève (2-3 pages)
**Annexe C** : Documentation API (extrait Swagger) (2-3 pages)
**Annexe D** : Schéma complet base de données (2 pages)
**Annexe E** : Exemples de tests TARL (2-3 pages)
**Annexe F** : Résultats tests IA détaillés (2 pages)
**Annexe G** : Glossaire (1 page)

---

## TOTAL ESTIMÉ : 110 pages

### Répartition :
- Pages préliminaires : 10 pages
- Introduction générale : 6 pages (✅)
- Chapitre 1 : 12 pages (✅)
- Chapitre 2 : 16 pages (⏳)
- Chapitre 3 : 24 pages (⏳)
- Chapitre 4 : 24 pages (⏳)
- Conclusion générale : 6 pages (⏳)
- Bibliographie : 4 pages (⏳)
- Annexes : 18 pages (⏳)

---

## LÉGENDE

✅ **CRÉÉ** : Fichier Markdown + Word disponible
⏳ **À CRÉER** : En cours de création
📊 **FIGURES** : Diagrammes à créer

---

## PROCHAINES ÉTAPES

1. ✅ Pages préliminaires (déjà existantes, à finaliser)
2. ✅ Introduction générale (TERMINÉE)
3. ✅ Chapitre 1 (TERMINÉ)
4. ⏳ Chapitre 2 : État de l'art (À CRÉER - condensé 16 pages)
5. ⏳ Chapitre 3 : Conception (À CRÉER - condensé 24 pages)
6. ⏳ Chapitre 4 : Réalisation (À CRÉER - condensé 24 pages)
7. ⏳ Conclusion générale (À CRÉER - 6 pages)
8. ⏳ Bibliographie (À CRÉER)
9. ⏳ Annexes (À CRÉER - condensées)

---

**Date de création** : 14/10/2025
**Statut** : En cours de construction
**Objectif** : Rapport de PFE complet, pertinent, bien structuré, ~110 pages

