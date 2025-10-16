# 👨‍🏫 Enseignants CE6 - Plateforme TARL

## 📋 Vue d'ensemble

Ce document décrit les 3 enseignants créés pour le niveau CE6 de la plateforme TARL.

## 👥 Liste des Enseignants

### 1. 👩‍🏫 Jalila Dib - Professeur de Français

**Informations personnelles:**
- **Nom complet:** Jalila Dib
- **Date de naissance:** 24 octobre 1979
- **Lieu de naissance:** Ouazzan
- **Matière:** Français
- **Niveau:** CE6

**Informations de connexion:**
- **Email:** `dib.jalila-enseignant@tarl.ma`
- **Mot de passe:** `dib2025!`

---

### 2. 👩‍🏫 Salima Bougar - Professeur de Mathématiques

**Informations personnelles:**
- **Nom complet:** Salima Bougar
- **Date de naissance:** 6 mai 1990
- **Lieu de naissance:** Fès
- **Matière:** Mathématiques
- **Niveau:** CE6

**Informations de connexion:**
- **Email:** `bougar.salima-enseignant@tarl.ma`
- **Mot de passe:** `bougar2025!`

---

### 3. 👨‍🏫 Hassan Errachidi - Professeur d'Arabe

**Informations personnelles:**
- **Nom complet:** Hassan Errachidi
- **Date de naissance:** 31 décembre 1965
- **Matière:** Arabe
- **Niveau:** CE6

**Informations de connexion:**
- **Email:** `errachidi.hassan-enseignant@tarl.ma`
- **Mot de passe:** `errachidi2025!`

---

## 🚀 Installation

### Méthode 1: Via fichier Batch (Recommandé)

1. Double-cliquez sur le fichier:
   ```
   database/create-3-teachers-ce6.bat
   ```

2. Le script va:
   - ✅ Vérifier que Docker est en cours d'exécution
   - ✅ Vérifier que PostgreSQL est actif
   - ✅ Créer les 3 comptes enseignants
   - ✅ Afficher un résumé des créations

### Méthode 2: Via PowerShell

1. Ouvrir PowerShell en tant qu'administrateur
2. Naviguer vers le dossier database:
   ```powershell
   cd "C:\Users\Toshiba\Desktop\STIDRAK\Plateforme_Tarl\database"
   ```
3. Exécuter le script:
   ```powershell
   .\create-3-teachers-ce6.ps1
   ```

### Méthode 3: Via Docker directement

1. Ouvrir un terminal
2. Exécuter:
   ```bash
   docker exec -i plateforme_tarl-postgres-1 psql -U postgres -f /docker-entrypoint-initdb.d/create-3-teachers-ce6.sql
   ```

## 📊 Structure des Données

### Table `users`
- **email:** Adresse email unique de l'enseignant
- **password:** Mot de passe au format `nom2025!`
- **role:** `TEACHER`
- **is_active:** `true`

### Table `teachers`
- **first_name:** Prénom de l'enseignant
- **last_name:** Nom de famille de l'enseignant
- **subject:** Matière enseignée (Français, Mathématiques, Arabe)
- **school:** École TARL
- **status:** `ACTIVE`
- **experience_years:** Calculé automatiquement selon l'âge

## ✅ Vérification

Après l'exécution du script, vous pouvez vérifier que les enseignants ont été créés en vous connectant à PostgreSQL:

```sql
-- Connexion à la base de données
\c tarl_users;

-- Vérifier les enseignants
SELECT 
    u.email,
    t.first_name || ' ' || t.last_name AS nom_complet,
    t.subject AS matiere,
    t.experience_years AS annees_experience
FROM users u
JOIN teachers t ON u.id = t.user_id
WHERE u.role = 'TEACHER'
ORDER BY t.subject;
```

## 🔐 Format des Mots de Passe

Les mots de passe suivent le format standard TARL:
- **Format:** `nom_de_famille2025!`
- **Exemples:**
  - Jalila Dib → `dib2025!`
  - Salima Bougar → `bougar2025!`
  - Hassan Errachidi → `errachidi2025!`

> **Note:** Les mots de passe sont stockés en texte clair dans la base de données (PlainTextPasswordEncoder).

## 📝 Connexion à la Plateforme

1. Accéder à la plateforme TARL: `http://localhost:3000`
2. Utiliser les identifiants de connexion fournis ci-dessus
3. Sélectionner le rôle "Enseignant"
4. Accéder au tableau de bord enseignant

## 🎯 Matières Enseignées

| Enseignant | Matière | Email |
|------------|---------|-------|
| Jalila Dib | Français | dib.jalila-enseignant@tarl.ma |
| Salima Bougar | Mathématiques | bougar.salima-enseignant@tarl.ma |
| Hassan Errachidi | Arabe | errachidi.hassan-enseignant@tarl.ma |

## 🔄 Mise à Jour

Si vous devez modifier les informations d'un enseignant:

```sql
-- Exemple: Modifier le téléphone de Jalila Dib
UPDATE teachers 
SET phone = '+212-6-XX-XX-XX-XX',
    updated_at = CURRENT_TIMESTAMP
WHERE user_id = (SELECT id FROM users WHERE email = 'dib.jalila-enseignant@tarl.ma');
```

## 🗑️ Suppression

Pour supprimer un enseignant (cascade sur la table teachers):

```sql
-- Exemple: Supprimer Hassan Errachidi
DELETE FROM users WHERE email = 'errachidi.hassan-enseignant@tarl.ma';
```

## 📞 Support

Pour toute question ou problème concernant les comptes enseignants, veuillez vérifier:
1. Que Docker est en cours d'exécution
2. Que PostgreSQL est actif
3. Que la base de données `tarl_users` existe
4. Que les tables `users` et `teachers` sont créées

## 📅 Historique

- **Date de création:** 8 octobre 2025
- **Niveau concerné:** CE6
- **Nombre d'enseignants:** 3
- **Matières couvertes:** Français, Mathématiques, Arabe
