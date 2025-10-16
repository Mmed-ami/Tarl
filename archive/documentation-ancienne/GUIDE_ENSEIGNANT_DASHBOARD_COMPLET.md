# 👨‍🏫 Guide Complet - Tableau de Bord Enseignant avec Groupes TARL

## 📋 Vue d'ensemble

Le tableau de bord enseignant offre une interface complète pour gérer :
- **Vue d'ensemble** : Dashboard personnel avec statistiques
- **Mes Classes** : Classes assignées pour administrer les tests
- **Groupes TARL** : Groupes homogènes créés après tests de positionnement
- **Évaluations** : Gestion des tests et évaluations
- **Interventions** : Suivi et ajustements pédagogiques

---

## 🎯 Méthodologie TARL

### Principe

La méthode **TARL (Teaching At Right Level)** regroupe les élèves selon leur **niveau de compétence réel** et non selon leur âge ou classe. 

### Flux de travail

```
1. Test de positionnement
   ↓
2. Évaluation du niveau (Pré-bases → Excellent)
   ↓
3. Création automatique de groupes homogènes
   ↓
4. Enseignement adapté par groupe
   ↓
5. Suivi de progression individuelle
```

### Niveaux de compétence

| Niveau | Code | Description |
|--------|------|-------------|
| **Pré-bases** | `pre_bases` | Numération élémentaire |
| **Débutant** | `debutant` | Opérations de base |
| **Intermédiaire** | `intermediaire` | Opérations avec retenue |
| **Avancé** | `avance` | Nombres jusqu'à 999 999 |
| **Excellent** | `excellent` | Problèmes complexes |

---

## 🗄️ Structure de la Base de Données

### Tables principales

#### 1. `classes`
```sql
-- Classes traditionnelles (CE1-CE6, groupes 1-4)
- class_name: VARCHAR (ex: 1AEP1, 6AEP4)
- level: VARCHAR (CE1-CE6)
- teacher_id: BIGINT (enseignant principal)
- current_students: INTEGER
```

#### 2. `tarl_groups`
```sql
-- Groupes TARL homogènes
- group_name: VARCHAR (ex: "Mathématiques - Débutant (CE4)")
- subject: VARCHAR (Mathématiques, Français, etc.)
- competence_level: VARCHAR (pre_bases, debutant, etc.)
- teacher_id: BIGINT
- auto_generated: BOOLEAN (créé automatiquement)
```

#### 3. `tarl_group_students`
```sql
-- Association élèves-groupes TARL
- group_id: BIGINT
- student_id: BIGINT
- entry_score: DECIMAL (score initial)
- current_progress: DECIMAL (progression actuelle)
- assignment_reason: VARCHAR (AUTO/MANUAL)
```

---

## 🚀 Installation

### 1. Initialiser les tables des groupes TARL

#### Option A: PowerShell
```powershell
cd database
.\init-tarl-groups.ps1
```

#### Option B: Batch
```cmd
cd database
init-tarl-groups.bat
```

#### Option C: Manuel
```bash
psql -h localhost -p 5432 -U tarl_user -d tarl_users -f database/tarl-groups-schema.sql
```

### 2. Vérification

```sql
-- Vérifier les tables
SELECT COUNT(*) FROM tarl_groups;
SELECT COUNT(*) FROM tarl_group_students;

-- Voir les vues
SELECT * FROM tarl_groups_teacher_stats;
SELECT * FROM tarl_group_students_details;
```

---

## 🔌 API Endpoints

### Dashboard

```http
GET /api/teachers/{teacherId}/dashboard
```
**Réponse :**
```json
{
  "teacherInfo": {
    "id": 1,
    "firstName": "Mohammed",
    "lastName": "Alami",
    "email": "m.alami@tarl.ma",
    "subject": "Mathématiques",
    "school": "École TARL"
  },
  "stats": {
    "totalStudents": 45,
    "totalClasses": 2,
    "totalTarlGroups": 5,
    "studentsInTarlGroups": 45,
    "averageProgress": 68.5,
    "studentsNeedingAttention": 8
  },
  "tarlGroups": [...],
  "recentActivities": [...]
}
```

### Groupes TARL

#### Obtenir les groupes d'un enseignant
```http
GET /api/teachers/{teacherId}/tarl-groups
```

#### Créer un groupe manuellement
```http
POST /api/teachers/{teacherId}/tarl-groups
Content-Type: application/json

{
  "groupName": "Mathématiques Avancé CE4",
  "subject": "Mathématiques",
  "competenceLevel": "avance",
  "levelDisplayName": "Avancé",
  "classLevel": "CE4",
  "description": "Groupe pour élèves avancés",
  "maxStudents": 15
}
```

#### Créer automatiquement tous les groupes
```http
POST /api/teachers/{teacherId}/tarl-groups/auto-create
Content-Type: application/json

{
  "subject": "Mathématiques",
  "classLevel": "CE4"
}
```

#### Détails d'un groupe avec élèves
```http
GET /api/teachers/tarl-groups/{groupId}
```

### Gestion des élèves dans les groupes

#### Assigner un élève
```http
POST /api/teachers/tarl-groups/{groupId}/students
Content-Type: application/json

{
  "studentId": 123,
  "entryScore": 75.5,
  "reason": "MANUAL"
}
```

#### Retirer un élève
```http
DELETE /api/teachers/tarl-groups/{groupId}/students/{studentId}
```

#### Mettre à jour la progression
```http
PUT /api/teachers/tarl-groups/{groupId}/students/{studentId}/progress
Content-Type: application/json

{
  "progress": 85.0
}
```

---

## 💻 Utilisation Frontend

### Accès au dashboard

```javascript
// Dans TeacherDashboardPage.jsx
import { getTeacherDashboard } from '../services/teacherService';

const fetchDashboard = async () => {
  const data = await getTeacherDashboard(teacherId);
  setDashboardData(data);
};
```

### Navigation entre onglets

Le dashboard propose 6 onglets :

1. **Vue d'ensemble** : Statistiques et activités récentes
2. **Mes Classes** : Classes traditionnelles assignées
3. **Gestion des Élèves** : Liste complète des élèves
4. **Groupes TARL** : Groupes homogènes
5. **Évaluations** : Tests et résultats
6. **Interventions** : Ajustements manuels

### Créer des groupes automatiquement

```javascript
const createAutoGroups = async () => {
  const response = await fetch(
    `/api/teachers/${teacherId}/tarl-groups/auto-create`,
    {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        subject: 'Mathématiques',
        classLevel: 'CE4'
      })
    }
  );
  const groups = await response.json();
  console.log('Groupes créés:', groups);
};
```

---

## 🎨 Interface Utilisateur

### Vue d'ensemble

Affiche 4 cartes de statistiques :
- **Total Élèves** : Nombre d'élèves sous votre responsabilité
- **Progression Moyenne** : Moyenne de tous vos groupes
- **Élèves à Suivre** : Progression < 50%
- **Groupes Actifs** : Nombre de groupes TARL actifs

### Groupes TARL

Chaque carte de groupe affiche :
- Nom du groupe
- Badge du niveau (couleur selon compétence)
- Nombre d'élèves
- Progression moyenne
- Barre de progression visuelle
- Boutons : **Détails** et **Modifier**

### Interventions

Permet de :
- Changer le niveau d'un élève
- Transférer un élève entre groupes
- Ajouter des notes

---

## ⚙️ Groupement Automatique

### Déclenchement

Le groupement automatique se déclenche après chaque test de positionnement :

```java
// Dans PlacementTestService.java
public void onTestCompletion(Long studentId, TestResult result) {
    autoGroupingService.processPlacementTestResults(
        studentId,
        result.getSubject(),
        result.getClassLevel(),
        result.getFinalLevel(),
        result.getFinalScore(),
        teacherId
    );
}
```

### Logique

1. **Vérifier les groupes** : Créer s'ils n'existent pas
2. **Assigner l'élève** : Au groupe correspondant à son niveau
3. **Enregistrer le score** : Score initial pour suivi
4. **Raison AUTO** : Marqué comme assignation automatique

---

## 📊 Exemples d'utilisation

### Scénario 1 : Après tests de positionnement CE4 Maths

```
45 élèves passent le test

Résultats :
- 8 élèves → Pré-bases
- 12 élèves → Débutant  
- 15 élèves → Intermédiaire
- 8 élèves → Avancé
- 2 élèves → Excellent

Action automatique :
✓ 5 groupes TARL créés
✓ 45 élèves assignés automatiquement
✓ Dashboard enseignant mis à jour
```

### Scénario 2 : Intervention manuelle

Un enseignant remarque qu'un élève progresse :

```
1. Onglet "Interventions"
2. Sélectionner l'élève
3. Nouveau groupe : "Avancé"
4. Raison : "TEACHER_OVERRIDE"
5. ✓ Élève transféré
```

---

## 🔍 Suivi et Monitoring

### Statistiques par groupe

```sql
SELECT * FROM tarl_groups_teacher_stats 
WHERE teacher_id = 1;
```

### Progression des élèves

```sql
SELECT 
    s.first_name,
    s.last_name,
    tg.group_name,
    tgs.entry_score,
    tgs.current_progress,
    (tgs.current_progress - tgs.entry_score) as improvement
FROM tarl_group_students_details tgs
JOIN students s ON tgs.student_id = s.id
JOIN tarl_groups tg ON tgs.group_id = tg.id
WHERE tg.teacher_id = 1
ORDER BY improvement DESC;
```

---

## 🎯 Bonnes pratiques

### Pour les enseignants

1. **Consulter régulièrement** le dashboard
2. **Surveiller la progression** de chaque groupe
3. **Intervenir rapidement** pour élèves < 50%
4. **Documenter** les changements manuels
5. **Communiquer** avec les élèves et parents

### Pour les administrateurs

1. **Vérifier** l'équilibre des groupes
2. **S'assurer** que tous les élèves sont assignés
3. **Monitorer** les performances globales
4. **Former** les enseignants à l'utilisation

---

## 🆘 Dépannage

### Problème : Groupes non créés après test

**Solution :**
```bash
# Vérifier le service
curl http://localhost:8081/api/teachers/1/tarl-groups

# Créer manuellement
curl -X POST http://localhost:8081/api/teachers/1/tarl-groups/auto-create \
  -H "Content-Type: application/json" \
  -d '{"subject":"Mathématiques","classLevel":"CE4"}'
```

### Problème : Élève non assigné

**Solution :**
```sql
-- Vérifier l'assignation
SELECT * FROM tarl_group_students WHERE student_id = 123;

-- Assigner manuellement via API
POST /api/teachers/tarl-groups/{groupId}/students
```

---

## 📞 Support

Pour toute question ou problème :
- **Email** : support@tarl.ma
- **Documentation** : `/docs`
- **Logs** : `backend/logs/application.log`

---

## 🎓 Ressources

- [Méthodologie TARL](https://www.pratham.org/about/teaching-at-the-right-level/)
- [Guide Tests de Positionnement](PLACEMENT_TESTS_README.md)
- [Guide Gestion Classes](GESTION_CLASSES_README.md)
- [API Documentation](DOCUMENTATION_ENDPOINTS_GESTION_UTILISATEURS.md)

---

**Date de création** : 9 Octobre 2025  
**Version** : 1.0  
**Dernière mise à jour** : 9 Octobre 2025

