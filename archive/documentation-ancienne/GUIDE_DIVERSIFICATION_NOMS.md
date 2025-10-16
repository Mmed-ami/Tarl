# Guide de Diversification des Noms d'Étudiants

## 🎯 Objectif
Ce guide explique comment diversifier les noms de famille dans la base de données pour que chaque nom apparaisse **au maximum 2 fois**.

## 📋 Problème
Actuellement, certains noms de famille apparaissent de nombreuses fois dans la base de données (ex: "Alami" peut apparaître 50 fois, "Bennani" 40 fois, etc.), ce qui crée trop de duplication.

## ✅ Solution
Le script va automatiquement:
1. Identifier tous les noms qui apparaissent plus de 2 fois
2. Remplacer les occurrences excédentaires (3ème, 4ème, 5ème, etc.) par de nouveaux noms marocains
3. Garantir que chaque nom n'apparaît que 1 ou 2 fois maximum

## 📝 Liste de Noms Disponibles
Le script utilise une base de **200+ noms marocains authentiques** classés par lettre (A-Z):
- **A**: Alami, Amrani, Azzouzi, Alaoui, etc.
- **B**: Benjelloun, Berrada, Bennani, Bouzid, etc.
- **C**: Chaoui, Chraibi, Cherkaoui, etc.
- **D**: Drissi, Daoudi, Driouch, etc.
- **E**: El Amrani, El Fassi, El Idrissi, etc.
- Et ainsi de suite jusqu'à Z...

## 🚀 Comment Utiliser

### Option 1: Double-clic (Plus Simple)
1. Double-cliquez sur `executer-diversification.bat`
2. Le script va d'abord analyser l'état actuel
3. Il vous demandera confirmation
4. Tapez `O` et appuyez sur Entrée pour continuer

### Option 2: PowerShell
```powershell
.\executer-diversification.ps1
```

### Option 3: Vérification seulement (sans modification)
Si vous voulez juste voir l'état actuel sans rien changer:
```powershell
.\verifier-noms-duplications.ps1
```

## 📊 Ce que vous verrez

### 1. Analyse Initiale
```
=== Statistiques des duplications ===
Total étudiants: 600
Noms uniques: 45
Noms avec 1 occurrence: 5
Noms avec 2 occurrences: 10
Noms avec 3+ occurrences: 30
Max occurrences d'un nom: 50
```

### 2. Noms Problématiques
```
=== Noms qui dépassent 2 occurrences ===
last_name     | nombre_occurrences
--------------+-------------------
Alami         | 50
Bennani       | 40
El Fassi      | 35
...
```

### 3. Après Diversification
```
=== Statistiques des duplications ===
Total étudiants: 600
Noms uniques: 300
Noms avec 1 occurrence: 200
Noms avec 2 occurrences: 100
Noms avec 3+ occurrences: 0  ← Plus aucun nom dupliqué!
```

## 🔄 Processus Détaillé

1. **Analyse**: Le script compte combien de fois chaque nom apparaît
2. **Identification**: Il trouve tous les noms avec plus de 2 occurrences
3. **Sélection**: Pour chaque occurrence excédentaire, il choisit un nouveau nom aléatoire
4. **Vérification**: Il s'assure que le nouveau nom n'est pas déjà utilisé 2 fois
5. **Mise à jour**: Il remplace l'ancien nom par le nouveau
6. **Confirmation**: Il affiche un rapport final

## 📝 Exemple de Transformation

**Avant:**
```
ID  | Prénom    | Nom de famille | Niveau
----|-----------|----------------|-------
1   | Fatima    | Alami          | CE1
2   | Ahmed     | Alami          | CE2
3   | Sara      | Alami          | CE3   ← Va changer
4   | Youssef   | Alami          | CE4   ← Va changer
5   | Khadija   | Alami          | CE5   ← Va changer
```

**Après:**
```
ID  | Prénom    | Nom de famille | Niveau
----|-----------|----------------|-------
1   | Fatima    | Alami          | CE1   ✓ (1ère occurrence)
2   | Ahmed     | Alami          | CE2   ✓ (2ème occurrence)
3   | Sara      | Guessous       | CE3   ✓ (nouveau nom)
4   | Youssef   | Kettani        | CE4   ✓ (nouveau nom)
5   | Khadija   | Ouazzani       | CE5   ✓ (nouveau nom)
```

## ⚠️ Important

1. **Sauvegarde**: Le script utilise une transaction SQL (BEGIN/COMMIT), donc si quelque chose se passe mal, aucune modification ne sera appliquée.

2. **Pas de perte de données**: Seuls les noms de famille sont modifiés. Les prénoms, emails, mots de passe, niveaux, etc. restent **identiques**.

3. **Format des emails**: Les emails ne sont **pas modifiés** car ils utilisent déjà un format unique (`prenom.nom.id@tarl.ma`).

4. **Mots de passe**: Les mots de passe restent au format `nom2025!` avec l'ancien nom. Si vous voulez les mettre à jour aussi, utilisez le script de migration des mots de passe séparément.

## 🛠️ Fichiers Créés

- `verifier-noms-duplications.ps1` - Analyse l'état actuel
- `diversifier-noms-etudiants.sql` - Script SQL de diversification
- `executer-diversification.ps1` - Script PowerShell principal
- `executer-diversification.bat` - Lanceur double-clic

## 🔍 Vérification Manuelle

Si vous voulez vérifier manuellement dans la base de données:

```sql
-- Voir tous les noms et leur nombre d'occurrences
SELECT last_name, COUNT(*) as occurrences
FROM students
GROUP BY last_name
ORDER BY occurrences DESC;

-- Voir seulement les noms avec plus de 2 occurrences
SELECT last_name, COUNT(*) as occurrences
FROM students
GROUP BY last_name
HAVING COUNT(*) > 2;
```

## 📞 Besoin d'Aide?

Si vous avez des questions ou des problèmes:
1. Vérifiez que Docker est démarré
2. Vérifiez que la base de données est accessible (port 5433)
3. Regardez les messages d'erreur dans le terminal
4. Le script est **sécurisé** - il ne supprimera jamais d'étudiants

## ✨ Résultat Final

Après l'exécution du script:
- ✅ Chaque nom de famille apparaît **au maximum 2 fois**
- ✅ Grande diversité de noms marocains authentiques
- ✅ Plus de duplication excessive
- ✅ Base de données plus réaliste et professionnelle

Bonne diversification! 🎉

