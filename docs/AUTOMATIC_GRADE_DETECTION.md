# Détection Automatique du Niveau Scolaire

## Vue d'ensemble

Le système de détection automatique du niveau scolaire permet d'afficher automatiquement les tests de positionnement appropriés selon le niveau de l'élève connecté, sans intervention manuelle.

## Fonctionnement

### 1. Détection du Niveau

Le système récupère le niveau scolaire de l'élève depuis son profil utilisateur et le mappe automatiquement vers les niveaux AP (Année Primaire) utilisés par la plateforme TARL.

```javascript
// Exemple de détection
const user = {
  classLevel: 'CE2',  // Niveau français
  gradeLevel: 'AP2'   // Niveau AP (alternatif)
};

const detectedLevel = tarlTestService.detectStudentGradeLevel(user);
// Résultat: 'AP2'
```

### 2. Mapping des Niveaux

| Niveau Français | Niveau AP | Description |
|----------------|-----------|-------------|
| CE1 | AP1 | 1ère année primaire |
| CE2 | AP2 | 2ème année primaire |
| CM1 | AP3 | 3ème année primaire |
| CM2 | AP4 | 4ème année primaire |
| 6ème | AP5 | 5ème année primaire |
| 5ème | AP6 | 6ème année primaire |

### 3. Récupération des Tests

Une fois le niveau détecté, le système récupère automatiquement tous les tests disponibles pour ce niveau :

```javascript
// Récupération automatique des tests
const tests = tarlTestService.getAvailableTestsForUser(currentUser);
// Retourne: { math: [...], french: [...], arabic: [...] }
```

## Implémentation

### Service TARL (`tarlTestService.js`)

```javascript
export const tarlTestService = {
  // Détecter automatiquement le niveau scolaire
  detectStudentGradeLevel: (user) => {
    if (!user) return 'AP2'; // Niveau par défaut
    
    const studentGradeLevel = user.classLevel || user.gradeLevel;
    
    if (!studentGradeLevel) return 'AP2';
    
    const gradeMapping = {
      'CE1': 'AP1', 'CE2': 'AP2', 'CM1': 'AP3',
      'CM2': 'AP4', '6ème': 'AP5', '5ème': 'AP6'
    };
    
    return gradeMapping[studentGradeLevel] || 'AP2';
  },

  // Récupérer les tests pour un utilisateur
  getAvailableTestsForUser: (user, subjects = ['math', 'french', 'arabic']) => {
    const gradeLevel = tarlTestService.detectStudentGradeLevel(user);
    return tarlTestService.getAvailableTests(gradeLevel, subjects);
  }
};
```

### Page de Tests (`PlacementTestPage.jsx`)

```javascript
useEffect(() => {
  if (currentUser) {
    // Détection automatique
    const detectedGradeLevel = tarlTestService.detectStudentGradeLevel(currentUser);
    setGradeLevel(detectedGradeLevel);
    
    // Récupération des tests
    const tests = tarlTestService.getAvailableTestsForUser(currentUser);
    setAvailableTests(tests);
    setLoading(false);
  }
}, [currentUser]);
```

## Interface Utilisateur

### Affichage du Niveau Détecté

L'interface affiche clairement :
- Le niveau scolaire détecté automatiquement
- Le nombre de tests disponibles
- Les tests spécifiques à ce niveau

### Messages Informatifs

- **Tests disponibles** : Affichage du nombre total de tests
- **Aucun test** : Message d'alerte si aucun test n'est disponible
- **Détection automatique** : Indication que le niveau a été détecté automatiquement

## Avantages

### 1. Simplicité d'Utilisation
- L'élève n'a pas besoin de sélectionner son niveau
- Interface adaptée automatiquement
- Expérience utilisateur fluide

### 2. Cohérence des Données
- Utilisation des données du profil utilisateur
- Pas de risque d'erreur de sélection
- Mise à jour automatique si le niveau change

### 3. Flexibilité
- Support des différents formats de niveau
- Mapping automatique entre systèmes
- Niveau par défaut en cas d'absence de données

## Gestion des Cas Particuliers

### 1. Utilisateur Non Connecté
```javascript
// Niveau par défaut
const defaultLevel = 'AP2';
```

### 2. Niveau Non Reconnu
```javascript
// Utilisation du niveau par défaut
return gradeMapping[studentGradeLevel] || 'AP2';
```

### 3. Aucun Test Disponible
```javascript
// Affichage d'un message d'alerte
if (!hasAvailableTests()) {
  // Message: "Aucun test disponible pour votre niveau"
}
```

## Configuration

### Ajout de Nouveaux Niveaux

Pour ajouter un nouveau niveau, modifier le mapping dans `tarlTestService.js` :

```javascript
const gradeMapping = {
  'CE1': 'AP1',
  'CE2': 'AP2',
  'CM1': 'AP3',
  'CM2': 'AP4',
  '6ème': 'AP5',
  '5ème': 'AP6',
  'NOUVEAU_NIVEAU': 'AP7'  // Ajout ici
};
```

### Modification du Niveau Par Défaut

```javascript
// Dans detectStudentGradeLevel
if (!user) return 'AP2'; // Changer ici
```

## Tests et Validation

### Tests Unitaires

```javascript
// Test de détection du niveau
test('should detect CE2 level correctly', () => {
  const user = { classLevel: 'CE2' };
  const result = tarlTestService.detectStudentGradeLevel(user);
  expect(result).toBe('AP2');
});

// Test de récupération des tests
test('should get tests for user level', () => {
  const user = { classLevel: 'CE2' };
  const tests = tarlTestService.getAvailableTestsForUser(user);
  expect(tests).toHaveProperty('math');
  expect(tests).toHaveProperty('french');
  expect(tests).toHaveProperty('arabic');
});
```

## Maintenance

### Vérification Régulière
- Contrôler la cohérence des mappings
- Vérifier la disponibilité des tests
- Tester avec différents profils utilisateurs

### Mise à Jour
- Ajouter de nouveaux niveaux si nécessaire
- Modifier les mappings selon les besoins
- Adapter les messages d'interface

## Conclusion

Le système de détection automatique du niveau scolaire améliore significativement l'expérience utilisateur en :
- Simplifiant l'accès aux tests
- Assurant la cohérence des données
- Adaptant automatiquement l'interface
- Réduisant les erreurs de sélection

Cette fonctionnalité est essentielle pour une plateforme éducative moderne et accessible.
