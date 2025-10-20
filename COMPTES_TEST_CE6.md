# 🔑 Comptes de Test - Plateforme TARL CE6

> Tous les comptes disponibles pour tester la plateforme

---

## 👨‍💼 Directeur

**Accès complet à la plateforme**

| Champ | Valeur |
|-------|--------|
| **Nom** | Mohammed Amine ELBOUHALI |
| **Email** | `directeur@tarl.ma` |
| **Mot de passe** | `elbouhali2025!` |
| **Rôle** | DIRECTOR |
| **Accès** | Vue d'ensemble complète, tous les niveaux, toutes les classes, analytics |

---

## 👨‍🏫 Enseignants CE6

### 1. Enseignant Mathématiques

| Champ | Valeur |
|-------|--------|
| **Nom** | Rachid Mamoun |
| **Email** | `rachid.mamoun-teacher@tarl.ma` |
| **Mot de passe** | `mamoun2025!` |
| **Matière** | Mathématiques |
| **Niveau** | CE6 |

### 2. Enseignant Français

| Champ | Valeur |
|-------|--------|
| **Nom** | Loubna Mansouri |
| **Email** | `loubna.mansouri-teacher@tarl.ma` |
| **Mot de passe** | `mansouri2025!` |
| **Matière** | Français |
| **Niveau** | CE6 |

### 3. Enseignant Arabe

| Champ | Valeur |
|-------|--------|
| **Nom** | Hanane Mani |
| **Email** | `hanane.mani-teacher@tarl.ma` |
| **Mot de passe** | `mani2025!` |
| **Matière** | Arabe |
| **Niveau** | CE6 |

---

## 🎓 Étudiants CE6

**Pattern des comptes étudiants:**
- **Email:** `[CODE]@tarl.ma`
- **Mot de passe:** `[CODE]` (même que le préfixe de l'email)

### Exemples d'étudiants CE6 actifs:

| # | Nom (Arabe) | Email | Mot de passe |
|---|-------------|-------|--------------|
| 1 | بسمة ايت عمر | `D197009710@tarl.ma` | `D197009710` |
| 2 | اسيد بوعلي | `D197082657@tarl.ma` | `D197082657` |
| 3 | فردوس بيباوي | `D198009726@tarl.ma` | `D198009726` |
| 4 | آية بوشتاوي | `D198009735@tarl.ma` | `D198009735` |
| 5 | طه الحاتمي | `D199009651@tarl.ma` | `D199009651` |

**Total:** 132 étudiants CE6 actifs dans la base

---

## 🧪 Tests Disponibles CE6

| ID | Matière | Nom du Test | Questions | Objectifs |
|----|---------|-------------|-----------|-----------|
| 6 | Mathématiques | Test de Positionnement Mathématiques CE6 | 30 | 10 |
| 12 | Français | Test de Positionnement Français CE6 | 30 | 10 |
| 18 | Arabe | Test de Positionnement Arabe CE6 | 30 | 10 |

**Total:** 90 questions CE6 (3 niveaux de difficulté par objectif)

---

## 🌐 Accès à la Plateforme

### Frontend (Interface Utilisateur)
```
URL: http://localhost:3001
```

### API Gateway
```
URL: http://localhost:8080
```

### Base de Données (via Docker)
```bash
docker exec -it tarl_postgres psql -U postgres -d tarl_users
docker exec -it tarl_postgres psql -U postgres -d tarl_assessments
```

---

## 📝 Scénarios de Test Recommandés

### Scénario 1: Étudiant passe un test

1. **Connexion:** `D197009710@tarl.ma` / `D197009710`
2. **Sélectionner:** Test de Mathématiques CE6
3. **Passer le test:** Répondre aux 30 questions
4. **Voir résultats:** Score, niveau, parcours recommandé

### Scénario 2: Enseignant consulte les résultats

1. **Connexion:** `rachid.mamoun-teacher@tarl.ma` / `mamoun2025!`
2. **Accéder:** Tableau de bord enseignant
3. **Consulter:** Liste des élèves CE6
4. **Détails:** Voir les résultats d'un élève

### Scénario 3: Directeur analyse les performances

1. **Connexion:** `directeur@tarl.ma` / `elbouhali2025!`
2. **Vue d'ensemble:** Statistiques CE6 (132 élèves)
3. **Comparaison:** Performance par matière
4. **Export:** Données pour rapport

---

## 🔒 Note de Sécurité

**⚠️ IMPORTANT pour la Production:**

Les mots de passe actuels ne sont **PAS hashés** en base de données. C'est acceptable pour un MVP/PFE, mais pour une mise en production:

1. **Hasher tous les mots de passe** avec BCrypt (Spring Security)
2. **Implémenter la rotation des tokens** JWT
3. **Ajouter la validation 2FA** pour les directeurs
4. **Configurer HTTPS** sur tous les endpoints
5. **Mettre en place des politiques** de mots de passe forts

---

## 📊 Données de Test

### Distribution des Niveaux

```sql
-- Nombre d'élèves par niveau
SELECT class_level, COUNT(*) as nb_etudiants 
FROM students 
WHERE status = 'ACTIVE' 
GROUP BY class_level 
ORDER BY class_level;
```

### Tests Passés (à vérifier)

```sql
-- Nombre de tests passés par matière CE6
SELECT pt.subject, COUNT(tr.id) as nb_tests 
FROM placement_tests pt 
LEFT JOIN test_results tr ON pt.id = tr.test_id 
WHERE pt.level = 'CE6' 
GROUP BY pt.subject;
```

---

## 🆘 Support Rapide

### Problème: "Invalid credentials"

**Solution:**
- Vérifier que vous utilisez le bon email/mot de passe du tableau ci-dessus
- Les mots de passe sont sensibles à la casse
- Pas d'espaces avant/après

### Problème: "Token expired"

**Solution:**
- Se reconnecter pour obtenir un nouveau token
- Les tokens JWT expirent après 1 heure (3600000 ms)

### Problème: "Test not found"

**Solution:**
- Vérifier que les tests CE6 sont bien en base:
```bash
docker exec tarl_postgres psql -U postgres -d tarl_assessments -c "SELECT * FROM placement_tests WHERE level = 'CE6';"
```

---

**Dernière mise à jour:** 19 Octobre 2025  
**Version:** 1.0 - MVP CE6

