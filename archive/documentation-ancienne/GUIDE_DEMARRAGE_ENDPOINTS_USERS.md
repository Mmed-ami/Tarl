# 🚀 Guide de Démarrage Rapide - Endpoints Gestion Utilisateurs

## ✅ Ce qui a été fait

Les endpoints pour **modifier** et **supprimer** les utilisateurs (élèves et enseignants) ont été implémentés avec succès !

### Nouveautés
- ✅ **PUT /api/users/public/{id}** - Modifier un utilisateur
- ✅ **DELETE /api/users/public/{id}** - Supprimer un utilisateur (déjà existant)
- ✅ Support complet pour Student, Teacher, Admin
- ✅ Mise à jour partielle (seuls les champs fournis sont modifiés)
- ✅ Documentation complète
- ✅ Script de test automatisé

---

## 🎯 Démarrage Rapide

### 1️⃣ Démarrer les services

```bash
.\demarrer-plateforme.bat
```

OU si vous voulez démarrer uniquement le service auth :

```bash
cd backend/auth-service
mvn spring-boot:run
```

### 2️⃣ Attendre le démarrage

Attendez environ 30 secondes que le service démarre complètement.

### 3️⃣ Tester les endpoints

```powershell
.\test-user-endpoints.ps1
```

---

## 📖 Utilisation des Endpoints

### 🔍 Récupérer tous les utilisateurs

```powershell
Invoke-RestMethod -Uri "http://localhost:8081/api/users/public/all" -Method GET
```

### ✏️ Modifier un utilisateur

#### Exemple : Modifier un élève

```powershell
$updateData = @{
    firstName = "Ahmed"
    lastName = "Alami"
    classLevel = "CE4"
    parentPhone = "+212600000000"
    parentEmail = "parent@example.com"
} | ConvertTo-Json

Invoke-RestMethod -Uri "http://localhost:8081/api/users/public/1" `
    -Method PUT `
    -ContentType "application/json" `
    -Body $updateData
```

#### Exemple : Modifier un enseignant

```powershell
$updateData = @{
    firstName = "Fatima"
    lastName = "Bennani"
    subject = "Mathématiques"
    phone = "+212700000000"
    experienceYears = 10
} | ConvertTo-Json

Invoke-RestMethod -Uri "http://localhost:8081/api/users/public/2" `
    -Method PUT `
    -ContentType "application/json" `
    -Body $updateData
```

### 🗑️ Supprimer un utilisateur

⚠️ **ATTENTION : Cette action est irréversible !**

```powershell
Invoke-RestMethod -Uri "http://localhost:8081/api/users/public/1" -Method DELETE
```

---

## 🎨 Intégration Frontend

### Configuration API (déjà en place)

Les endpoints sont configurés dans `frontend/src/config/api.js` :

```javascript
USERS: {
  ALL: `${API_CONFIG.USER_BASE_URL}/users/public/all`,
  UPDATE: (id) => `${API_CONFIG.USER_BASE_URL}/users/public/${id}`,
  DELETE: (id) => `${API_CONFIG.USER_BASE_URL}/users/public/${id}`,
}
```

### Exemple d'utilisation dans React

```javascript
import { API_ENDPOINTS } from '../config/api';

// Fonction pour modifier un utilisateur
const handleUpdateUser = async (userId, userData) => {
  try {
    const response = await fetch(API_ENDPOINTS.USERS.UPDATE(userId), {
      method: 'PUT',
      headers: {
        'Content-Type': 'application/json'
      },
      body: JSON.stringify(userData)
    });
    
    if (!response.ok) {
      throw new Error('Erreur lors de la mise à jour');
    }
    
    const result = await response.json();
    console.log('Utilisateur mis à jour:', result.message);
    
    // Rafraîchir la liste des utilisateurs
    fetchUsers();
    
  } catch (error) {
    console.error('Erreur:', error);
    alert('Erreur lors de la mise à jour de l\'utilisateur');
  }
};

// Fonction pour supprimer un utilisateur
const handleDeleteUser = async (userId) => {
  // Demander confirmation
  if (!window.confirm('Êtes-vous sûr de vouloir supprimer cet utilisateur ?')) {
    return;
  }
  
  try {
    const response = await fetch(API_ENDPOINTS.USERS.DELETE(userId), {
      method: 'DELETE'
    });
    
    if (!response.ok) {
      throw new Error('Erreur lors de la suppression');
    }
    
    const result = await response.json();
    console.log('Utilisateur supprimé:', result.message);
    
    // Rafraîchir la liste des utilisateurs
    fetchUsers();
    
  } catch (error) {
    console.error('Erreur:', error);
    alert('Erreur lors de la suppression de l\'utilisateur');
  }
};
```

### Exemple de composant React

```jsx
function UserManagementPage() {
  const [users, setUsers] = useState([]);
  const [editingUser, setEditingUser] = useState(null);
  
  // Charger les utilisateurs
  useEffect(() => {
    fetchUsers();
  }, []);
  
  const fetchUsers = async () => {
    const response = await fetch(API_ENDPOINTS.USERS.ALL);
    const data = await response.json();
    setUsers(data);
  };
  
  const handleEdit = (user) => {
    setEditingUser(user);
    // Ouvrir une modale de modification
  };
  
  const handleUpdate = async (userData) => {
    await handleUpdateUser(editingUser.id, userData);
    setEditingUser(null);
  };
  
  const handleDelete = async (userId) => {
    await handleDeleteUser(userId);
  };
  
  return (
    <div>
      <h1>Gestion des Utilisateurs</h1>
      <table>
        <thead>
          <tr>
            <th>ID</th>
            <th>Nom</th>
            <th>Email</th>
            <th>Rôle</th>
            <th>Actions</th>
          </tr>
        </thead>
        <tbody>
          {users.map(user => (
            <tr key={user.id}>
              <td>{user.id}</td>
              <td>{user.firstName} {user.lastName}</td>
              <td>{user.email}</td>
              <td>{user.role}</td>
              <td>
                <button onClick={() => handleEdit(user)}>✏️ Modifier</button>
                <button onClick={() => handleDelete(user.id)}>🗑️ Supprimer</button>
              </td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}
```

---

## 📊 Champs disponibles

### Pour un Étudiant (Student)
```javascript
{
  email: "student@tarl.ma",           // Optionnel
  password: "alami2025!",              // Optionnel
  isActive: true,                      // Optionnel
  firstName: "Ahmed",                  // Optionnel
  lastName: "Alami",                   // Optionnel
  dateOfBirth: "2015-05-10",          // Optionnel (YYYY-MM-DD)
  classLevel: "CE4",                   // Optionnel (CE1-CE6)
  school: "École TARL",               // Optionnel
  parentPhone: "+212600000000",        // Optionnel
  parentEmail: "parent@example.com",   // Optionnel
  address: "123 Rue Example, Casa"     // Optionnel
}
```

### Pour un Enseignant (Teacher)
```javascript
{
  email: "teacher@tarl.ma",            // Optionnel
  password: "bennani2025!",            // Optionnel
  isActive: true,                      // Optionnel
  firstName: "Fatima",                 // Optionnel
  lastName: "Bennani",                 // Optionnel
  subject: "Mathématiques",           // Optionnel
  school: "École TARL",               // Optionnel
  phone: "+212700000000",              // Optionnel
  experienceYears: 10,                 // Optionnel
  qualifications: "Master Math..."     // Optionnel
}
```

---

## 📚 Documentation complète

Pour plus de détails, consultez :

- **DOCUMENTATION_ENDPOINTS_GESTION_UTILISATEURS.md** - Documentation complète des endpoints
- **IMPLEMENTATION_ENDPOINTS_USERS.md** - Détails de l'implémentation

---

## 🧪 Test Rapide

### Étape 1 : Vérifier que le service est actif

```powershell
Invoke-RestMethod -Uri "http://localhost:8081/api/users/public/all" -Method GET
```

Si vous obtenez une liste d'utilisateurs, le service est actif ! ✅

### Étape 2 : Tester la modification

```powershell
# Récupérer l'ID d'un utilisateur
$users = Invoke-RestMethod -Uri "http://localhost:8081/api/users/public/all" -Method GET
$userId = $users[0].id

# Modifier cet utilisateur
$updateData = @{
    firstName = "Test"
    lastName = "Updated"
} | ConvertTo-Json

Invoke-RestMethod -Uri "http://localhost:8081/api/users/public/$userId" `
    -Method PUT `
    -ContentType "application/json" `
    -Body $updateData
```

### Étape 3 : Vérifier la modification

```powershell
Invoke-RestMethod -Uri "http://localhost:8081/api/users/public/all" -Method GET
```

Vous devriez voir les modifications appliquées ! ✅

---

## ⚠️ Notes Importantes

1. **Mots de passe TARL** : Format `nom2025!` (nom en minuscules + "2025!")

2. **Mise à jour partielle** : Vous n'êtes pas obligé d'envoyer tous les champs. Seuls les champs fournis seront modifiés.

3. **Suppression irréversible** : La suppression est définitive et supprime aussi le profil associé.

4. **Niveaux de classe** : CE1, CE2, CE3, CE4, CE5, CE6 (pas de CP ou CM)

---

## 🎯 Checklist de Test

- [ ] Service auth-service démarré
- [ ] Endpoint GET /api/users/public/all fonctionne
- [ ] Endpoint PUT /api/users/public/{id} testé avec un étudiant
- [ ] Endpoint PUT /api/users/public/{id} testé avec un enseignant
- [ ] Endpoint DELETE /api/users/public/{id} testé (optionnel)
- [ ] Intégration frontend testée
- [ ] Interface utilisateur mise à jour

---

## 🚀 Prochaines Étapes

1. **Démarrer la plateforme** :
   ```bash
   .\demarrer-plateforme.bat
   ```

2. **Exécuter les tests** :
   ```powershell
   .\test-user-endpoints.ps1
   ```

3. **Intégrer dans le frontend** :
   - Ajouter des boutons "Modifier" et "Supprimer"
   - Créer des modales de modification
   - Ajouter des confirmations de suppression

4. **Tester en conditions réelles** avec des utilisateurs réels

---

## 🎉 C'est Prêt !

Les endpoints sont **opérationnels** et prêts à être utilisés ! 🚀

Pour toute question ou problème, consultez la documentation complète dans :
- `DOCUMENTATION_ENDPOINTS_GESTION_UTILISATEURS.md`

**Bon développement ! 💻**

