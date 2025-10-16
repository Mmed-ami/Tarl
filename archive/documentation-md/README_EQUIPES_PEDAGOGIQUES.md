# 🎓 Équipes Pédagogiques - README

## ✅ Statut : OPÉRATIONNEL

La liaison entre le frontend et le backend pour les équipes pédagogiques est **complète et fonctionnelle**.

---

## 🚀 Accès Rapide

### URL de la page
```
http://localhost:3001/dashboard/equipes
```

### Connexion (Admin)
- **Email** : `admin@tarl.ma`
- **Mot de passe** : `admin123`

---

## 📋 Que pouvez-vous faire ?

### ✅ Visualiser les équipes
- 6 niveaux : CE1, CE2, CE3, CE4, CE5, CE6
- 3 matières par niveau : Mathématiques, Français, Arabe
- Voir les enseignants assignés à chaque niveau
- Voir le nombre de classes et d'élèves par niveau

### ✅ Modifier les affectations
- Changer un enseignant pour une matière
- Modifications sauvegardées en temps réel
- Notifications de succès/erreur

### ✅ Consulter les statistiques
- Total de classes par niveau
- Total d'élèves par niveau
- Statistiques globales de l'établissement

---

## 🔧 Démarrage

### 1. Démarrer le backend
```bash
cd backend/auth-service
mvn spring-boot:run
```
Le backend démarre sur **http://localhost:8081**

### 2. Démarrer le frontend
```bash
cd frontend
npm start
```
Le frontend démarre sur **http://localhost:3001**

### 3. Accéder à la page
Ouvrez votre navigateur : **http://localhost:3001/dashboard/equipes**

---

## 🧪 Tester la Liaison

### Option 1 : Script automatique
```bash
# Windows
tester-liaison-equipes.bat

# PowerShell
.\tester-liaison-equipes.ps1
```

### Option 2 : Accès direct
1. Démarrez backend + frontend
2. Ouvrez http://localhost:3001/dashboard/equipes
3. Si vous voyez les équipes → ✅ Tout fonctionne !

---

## 🗄️ Architecture

```
Frontend (React)
    ↓
teamService.js (API calls)
    ↓
http://localhost:8081/api/teams
    ↓
TeamController.java (Spring Boot)
    ↓
TeamService.java (Business Logic)
    ↓
LevelTeamRepository.java (JPA)
    ↓
PostgreSQL Database (tarl_users)
    ↓
Table: level_teams
```

---

## 📊 Données en Base

### Table : `level_teams`

| Champ | Type | Description |
|-------|------|-------------|
| id | BIGINT | Clé primaire |
| level | VARCHAR(10) | CE1, CE2, ..., CE6 |
| math_teacher_id | BIGINT | ID du prof de maths |
| french_teacher_id | BIGINT | ID du prof de français |
| arabic_teacher_id | BIGINT | ID du prof d'arabe |
| academic_year | VARCHAR(20) | 2024-2025 |
| created_at | TIMESTAMP | Date de création |
| updated_at | TIMESTAMP | Date de mise à jour |

### Données actuelles
- **6 équipes** (une par niveau)
- **18 enseignants** (3 par niveau)
- **26 classes** au total
- **650+ élèves** au total

---

## 🔌 Endpoints API

### GET /api/teams
Récupère toutes les équipes pédagogiques
```bash
curl http://localhost:8081/api/teams \
  -H "Authorization: Bearer {TOKEN}"
```

### GET /api/teams/level/{level}
Récupère l'équipe d'un niveau spécifique (ex: CE1)
```bash
curl http://localhost:8081/api/teams/level/CE1 \
  -H "Authorization: Bearer {TOKEN}"
```

### PUT /api/teams/level/{level}
Met à jour l'équipe d'un niveau
```bash
curl -X PUT http://localhost:8081/api/teams/level/CE1 \
  -H "Authorization: Bearer {TOKEN}" \
  -H "Content-Type: application/json" \
  -d '{"mathTeacherId": 1, "frenchTeacherId": 2, "arabicTeacherId": 3}'
```

### GET /api/teams/teacher/{teacherId}
Récupère l'équipe d'un enseignant
```bash
curl http://localhost:8081/api/teams/teacher/1 \
  -H "Authorization: Bearer {TOKEN}"
```

---

## 📁 Fichiers Importants

### Frontend
- `frontend/src/pages/DashboardPage.jsx` - Route principale
- `frontend/src/components/admin/TeamsManagementSidebar.jsx` - Interface
- `frontend/src/services/teamService.js` - Service API

### Backend
- `backend/auth-service/src/main/java/com/tarl/authservice/controller/TeamController.java` - API REST
- `backend/auth-service/src/main/java/com/tarl/authservice/service/TeamService.java` - Logique métier
- `backend/auth-service/src/main/java/com/tarl/authservice/repository/LevelTeamRepository.java` - Accès données
- `backend/auth-service/src/main/java/com/tarl/authservice/model/LevelTeam.java` - Entité JPA

### Base de données
- `create_level_teams.sql` - Script de création de la table

### Documentation
- `LIAISON_EQUIPES_PEDAGOGIQUES_COMPLETE.md` - Documentation complète
- `GUIDE_RAPIDE_EQUIPES.md` - Guide d'utilisation
- `DIAGRAMME_FLUX_EQUIPES.md` - Diagrammes de flux
- `RAPPORT_AFFECTATIONS_EQUIPES.md` - Rapport des affectations

---

## 🐛 Résolution de Problèmes

### Problème : Page vide ou erreur de chargement

**Solutions :**
1. Vérifiez que le backend est démarré (port 8081)
2. Vérifiez que le frontend est démarré (port 3001)
3. Vérifiez la console du navigateur pour les erreurs
4. Vérifiez que vous êtes bien connecté

### Problème : Erreur 401 (Non autorisé)

**Solutions :**
1. Reconnectez-vous
2. Vérifiez que votre token n'est pas expiré
3. Effacez le localStorage et reconnectez-vous

### Problème : Aucune équipe affichée

**Solutions :**
1. Vérifiez que la table `level_teams` existe :
```sql
SELECT * FROM level_teams;
```

2. Si la table est vide, exécutez le script :
```bash
psql -h localhost -U tarl_user -d tarl_users -f create_level_teams.sql
```

### Problème : Impossible de modifier une équipe

**Solutions :**
1. Vérifiez que vous êtes connecté en tant qu'admin
2. Vérifiez que l'enseignant sélectionné existe dans la base
3. Regardez les logs du backend pour plus d'informations

---

## 📚 Documentation Complète

Pour plus de détails, consultez :

1. **Architecture complète** : `LIAISON_EQUIPES_PEDAGOGIQUES_COMPLETE.md`
2. **Guide d'utilisation** : `GUIDE_RAPIDE_EQUIPES.md`
3. **Diagrammes de flux** : `DIAGRAMME_FLUX_EQUIPES.md`
4. **Rapport des affectations** : `RAPPORT_AFFECTATIONS_EQUIPES.md`

---

## ✨ Résumé

| Aspect | Statut |
|--------|--------|
| Frontend | ✅ Opérationnel |
| Backend | ✅ Opérationnel |
| Base de données | ✅ Configurée |
| API REST | ✅ Fonctionnelle |
| Authentification | ✅ Active |
| Interface | ✅ Intuitive |
| Documentation | ✅ Complète |

---

## 🎯 Prochaines Étapes

Vous pouvez maintenant :

1. ✅ **Accéder** à la page des équipes
2. ✅ **Visualiser** toutes les équipes pédagogiques
3. ✅ **Modifier** les affectations des enseignants
4. ✅ **Consulter** les statistiques
5. ✅ **Gérer** les 6 niveaux (CE1 à CE6)

---

## 🆘 Support

En cas de problème :

1. Consultez les fichiers de documentation
2. Exécutez le script de test : `tester-liaison-equipes.bat`
3. Vérifiez les logs du backend et frontend
4. Vérifiez que la base de données contient les bonnes données

---

**🎉 Tout est prêt ! Bonne utilisation !**

---

*Dernière mise à jour : 11 octobre 2025*

