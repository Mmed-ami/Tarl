# Banque de Questions TARL - Tests de Positionnement

## 📚 Structure

Cette banque contient **18 fichiers JSON** représentant tous les tests de positionnement TARL pour les niveaux CE1 à CE6.

### Organisation

- **6 niveaux** : CE1, CE2, CE3, CE4, CE5, CE6
- **3 matières** : Mathématiques, Arabe, Français
- **Total** : 18 fichiers JSON (6 × 3 = 18)

### Format des fichiers

Chaque fichier JSON contient :
- **test_info** : Informations générales (niveau, matière, durée, etc.)
- **objectifs** : 10 objectifs d'apprentissage
- **questions** : 30 questions (10 objectifs × 3 niveaux de difficulté)

### Nomenclature

Format : `{niveau}_{matiere}.json`

Exemples :
- `ce1_maths.json`
- `ce3_arabe.json`
- `ce6_francais.json`

### Structure d'une question

```json
{
  "id": 1,
  "objectif_numero": 1,
  "question": "Texte de la question",
  "question_ar": "نص السؤال بالعربية",
  "type": "MULTIPLE_CHOICE" ou "SHORT_ANSWER",
  "difficulte": "FACILE", "MOYENNE" ou "DIFFICILE",
  "ordre_difficulte": 1, 2 ou 3,
  "reponse_correcte": "Réponse",
  "options": ["A", "B", "C", "D"] (pour QCM),
  "explication": "Explication détaillée",
  "points": 1.0 ou 2.0,
  "duree_secondes": 60 à 180
}
```

### Niveaux de difficulté

- **FACILE** (1) : 1 point, 60-90 secondes
- **MOYENNE** (2) : 1-2 points, 90-120 secondes  
- **DIFFICILE** (3) : 2-3 points, 120-180 secondes

### Importation dans le backend

Ces fichiers JSON peuvent être importés dans le backend Spring Boot pour :
1. Initialiser la base de données
2. Créer des tests dynamiques
3. Gérer les questions de manière programmatique

### Statistiques

- **Total questions** : 18 fichiers × 30 questions = **540 questions**
- **Questions par niveau** : 30 questions × 3 matières = 90 questions
- **Questions par matière** : 30 questions × 6 niveaux = 180 questions

---

**Date de création** : 17 Octobre 2025  
**Version** : 2.0 - Structure TARL complète

