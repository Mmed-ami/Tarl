# 👥 MISE EN PLACE DES ÉQUIPES PÉDAGOGIQUES

**Date:** 11 Octobre 2025  
**Statut:** ✅ Scripts créés - Prêts à exécuter

---

## 📋 Résumé

J'ai créé une **structure complète pour gérer les équipes pédagogiques** dans votre plateforme TARL.

### Concept

```
6 NIVEAUX (CE1-CE6)
    ↓
6 ÉQUIPES PÉDAGOGIQUES
    ↓
3 ENSEIGNANTS PAR ÉQUIPE
    ↓
Maths + Français + Arabe
    ↓
TOTAL: 18 ENSEIGNANTS
```

---

## ✅ Ce qui a été créé

### 1️⃣ Base de Données

| Fichier | Description |
|---------|-------------|
| `database/add-level-teams-table.sql` | Script SQL complet pour créer la table `level_teams` |
| `database/creer-equipes-pedagogiques.bat` | Script d'installation automatique (Windows CMD) |
| `database/creer-equipes-pedagogiques.ps1` | Script d'installation automatique (PowerShell) |
| `verifier-equipes-pedagogiques.bat` | Script de vérification rapide |
| `database/README_EQUIPES_PEDAGOGIQUES.md` | Documentation complète |

### 2️⃣ Structure SQL

**Table principale:**
```sql
level_teams
├─ id (PK)
├─ level (CE1-CE6)
├─ math_teacher_id
├─ french_teacher_id
├─ arabic_teacher_id
├─ academic_year
├─ created_at
└─ updated_at
```

**Vues SQL:**
- `view_team_summary` - Résumé des équipes avec statistiques
- `view_class_team_assignments` - Affectations détaillées par classe

### 3️⃣ Backend (Déjà Existant)

Le code backend existe déjà :
- ✅ `LevelTeam.java` - Modèle JPA
- ✅ `LevelTeamRepository.java` - Repository
- ✅ `TeamService.java` - Service métier
- ✅ Controller avec endpoints API REST

---

## 🚀 Installation - 3 Étapes

### Étape 1 : Démarrer PostgreSQL

```bash
# S'assurer que PostgreSQL tourne
docker-compose up -d postgres
```

### Étape 2 : Créer la Table

**Option A - Script Batch (Recommandé):**
```bash
cd database
creer-equipes-pedagogiques.bat
```

**Option B - Script PowerShell:**
```powershell
cd database
.\creer-equipes-pedagogiques.ps1
```

**Option C - Commande Directe:**
```bash
docker exec -i tarl_postgres psql -U postgres -d tarl_users < database/add-level-teams-table.sql
```

### Étape 3 : Vérifier

```bash
# Retour à la racine
cd ..

# Vérifier l'installation
verifier-equipes-pedagogiques.bat
```

---

## 📊 Résultat Attendu

### Après Installation

```
========================================
VERIFICATION DES EQUIPES PEDAGOGIQUES
========================================

[1/3] Verification de l'existence de la table...
[RESULTAT] ✓ La table level_teams existe

[2/3] Comptage des equipes...
 Nombre d'equipes
-------------------
                 6

[3/3] Affichage des equipes par niveau...

 Niveau | Classes | Eleves | Prof Maths      | Prof Francais  | Prof Arabe
--------+---------+--------+-----------------+----------------+-------------
 CE1    |       4 |    100 | Rachid ...      | Loubna ...     | Hanane ...
 CE2    |       4 |    100 | Lamia ...       | Azzedine ...   | Imane ...
 CE3    |       4 |    100 | Rabia ...       | Imane ...      | Nadia ...
 CE4    |       4 |    100 | Jalal ...       | Hajiba ...     | Hanae ...
 CE5    |       4 |    100 | Fatima Zahra .. | Jalila ...     | Mohammed ...
 CE6    |       4 |    100 | Salima ...      | Oumaima ...    | Abdelali ...
```

---

## 🎯 Utilisation

### Requêtes SQL Directes

```sql
-- Voir toutes les équipes
SELECT * FROM view_team_summary;

-- Équipe d'un niveau spécifique
SELECT * FROM view_team_summary WHERE niveau = 'CE6';

-- Affectations par classe
SELECT * FROM view_class_team_assignments;

-- Enseignants d'un élève (basé sur son niveau/classe)
SELECT 
    vt.prof_maths,
    vt.email_maths,
    vt.prof_francais,
    vt.email_francais,
    vt.prof_arabe,
    vt.email_arabe
FROM students s
JOIN classes c ON s.class_id = c.id
JOIN view_team_summary vt ON c.level = vt.niveau
WHERE s.user_id = :studentId;
```

### API REST

```bash
# Obtenir toutes les équipes
GET http://localhost:8081/api/teams

# Obtenir l'équipe CE6
GET http://localhost:8081/api/teams/level/CE6

# Obtenir l'équipe d'un enseignant
GET http://localhost:8081/api/teams/teacher/{teacherId}

# Obtenir les enseignants d'un élève
GET http://localhost:8081/api/teams/student/{studentId}/teachers

# Mettre à jour une équipe
PUT http://localhost:8081/api/teams/level/CE6
Body: {
  "mathTeacherId": 16,
  "frenchTeacherId": 17,
  "arabicTeacherId": 18
}
```

---

## 📈 Avantages de Cette Structure

| Avantage | Description |
|----------|-------------|
| ✅ **Simplicité** | Une table centrale pour toute la gestion |
| ✅ **Performance** | Vues SQL optimisées avec index |
| ✅ **Cohérence** | Un niveau = une équipe = 3 profs |
| ✅ **Évolutivité** | Support multi-années scolaires |
| ✅ **API Ready** | Backend déjà implémenté |
| ✅ **Dashboard Ready** | Vues SQL prêtes pour tableaux de bord |

---

## 🎓 Cas d'Usage Concrets

### 1. Dashboard Élève

```
👤 Élève: Ahmed (CE6, classe 6APG-2)
📚 Mes Enseignants:
   📐 Mathématiques: Salima (salima.prof@tarl.ma)
   📝 Français: Oumaima (oumaima.prof@tarl.ma)
   📖 Arabe: Abdelali (abdelali.prof@tarl.ma)
```

### 2. Dashboard Enseignant

```
👨‍🏫 Enseignant: Salima (Mathématiques CE6)
👥 Mon Équipe:
   📝 Français: Oumaima
   📖 Arabe: Abdelali
📊 Mes Classes: 6APG-1, 6APG-2, 6APG-3, 6APG-4
👨‍🎓 Mes Élèves: 100 élèves au total
```

### 3. Dashboard Admin

```
📊 Vue d'Ensemble:
   - 6 équipes actives (CE1-CE6)
   - 18 enseignants (6 Maths + 6 Français + 6 Arabe)
   - 24 classes (4 par niveau)
   - ~600 élèves
```

---

## 🔍 Vérification Point par Point

### ✅ Checklist Installation

- [ ] PostgreSQL démarré
- [ ] Script `creer-equipes-pedagogiques.bat` exécuté
- [ ] Aucune erreur affichée
- [ ] Script `verifier-equipes-pedagogiques.bat` exécuté
- [ ] 6 équipes affichées (CE1-CE6)
- [ ] Chaque équipe a 3 enseignants
- [ ] Vues SQL créées

### ✅ Checklist Fonctionnelle

- [ ] Peut consulter `view_team_summary`
- [ ] Peut consulter `view_class_team_assignments`
- [ ] Peut requêter les enseignants d'un élève
- [ ] Peut modifier une équipe (UPDATE)
- [ ] API REST fonctionne (si backend démarré)

---

## 🛠️ Maintenance Future

### Nouvelle Année Scolaire

```sql
-- Créer équipes 2025-2026 basées sur 2024-2025
INSERT INTO level_teams (level, math_teacher_id, french_teacher_id, arabic_teacher_id, academic_year)
SELECT level, math_teacher_id, french_teacher_id, arabic_teacher_id, '2025-2026'
FROM level_teams
WHERE academic_year = '2024-2025';
```

### Remplacer un Enseignant

```sql
-- Exemple: Remplacer prof de maths CE6
UPDATE level_teams
SET math_teacher_id = (SELECT id FROM teachers WHERE username = 'nouveau.prof'),
    updated_at = CURRENT_TIMESTAMP
WHERE level = 'CE6' AND academic_year = '2024-2025';
```

### Ajouter un Nouveau Niveau

```sql
-- Ajouter CE7 (si besoin)
INSERT INTO level_teams (level, math_teacher_id, french_teacher_id, arabic_teacher_id)
VALUES ('CE7', 
    (SELECT id FROM teachers WHERE subject='Mathématiques' AND grade_level='CE7'),
    (SELECT id FROM teachers WHERE subject='Français' AND grade_level='CE7'),
    (SELECT id FROM teachers WHERE subject='Arabe' AND grade_level='CE7')
);
```

---

## 📚 Documentation Complète

Consultez `database/README_EQUIPES_PEDAGOGIQUES.md` pour :
- Guide détaillé d'utilisation
- Toutes les requêtes SQL utiles
- Exemples d'API
- Dépannage
- Cas d'usage avancés

---

## 🎯 Prochaines Étapes Recommandées

1. ✅ **Installer la structure** (Étapes 1-3 ci-dessus)
2. ✅ **Vérifier les données** (Script de vérification)
3. ✅ **Tester les requêtes SQL** (Exemples dans README)
4. ✅ **Intégrer dans le frontend** (Dashboard élève/prof/admin)
5. ✅ **Documenter pour les utilisateurs finaux**

---

## 📞 Support

En cas de problème :

1. **Vérifier PostgreSQL:**
   ```bash
   docker ps | findstr tarl_postgres
   ```

2. **Voir les logs:**
   ```bash
   docker logs tarl_postgres
   ```

3. **Réinitialiser:**
   ```bash
   # Supprimer et recréer
   docker exec -it tarl_postgres psql -U postgres -d tarl_users -c "DROP TABLE IF EXISTS level_teams CASCADE;"
   cd database
   creer-equipes-pedagogiques.bat
   ```

4. **Consulter la documentation:**
   - `database/README_EQUIPES_PEDAGOGIQUES.md`
   - `ANALYSE_BASES_DONNEES_COMPLETE.md`

---

## ✨ Résumé Final

### ❌ État AVANT

- ❌ Pas de structure pour gérer les équipes
- ❌ Enseignants isolés, pas de notion d'équipe
- ❌ Difficulté à voir qui enseigne quoi à qui

### ✅ État APRÈS (Une fois installé)

- ✅ Table `level_teams` créée et peuplée
- ✅ 6 équipes définies (CE1-CE6)
- ✅ 3 enseignants par équipe bien structurés
- ✅ Vues SQL prêtes pour dashboards
- ✅ API REST opérationnelle
- ✅ Documentation complète

---

**🎉 TOUT EST PRÊT ! Il ne reste plus qu'à exécuter les scripts d'installation !**

```bash
# 3 commandes à exécuter:
docker-compose up -d postgres
cd database && creer-equipes-pedagogiques.bat
cd .. && verifier-equipes-pedagogiques.bat
```

---

**Date:** 11 Octobre 2025  
**Version:** 1.0  
**Auteur:** Plateforme TARL - Système de Gestion des Équipes Pédagogiques

