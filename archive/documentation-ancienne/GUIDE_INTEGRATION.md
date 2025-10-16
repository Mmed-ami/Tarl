# Guide d'Intégration - Nouvelles Fonctionnalités de Gestion des Utilisateurs

## 🚀 Démarrage Rapide

Ce guide vous aidera à intégrer rapidement les nouvelles fonctionnalités de gestion des utilisateurs dans votre application TARL.

## 📦 Étape 1 : Installation des Dépendances

```bash
cd frontend
npm install xlsx
```

## 🔗 Étape 2 : Mise à Jour des Routes

### Ajout des Nouvelles Routes

Mettez à jour votre fichier de routes principal (généralement `App.jsx` ou `router.jsx`) :

```jsx
import EnhancedUserManagementPage from './pages/EnhancedUserManagementPage';
import EnhancedStudentManagementPage from './pages/EnhancedStudentManagementPage';
import AdminManagementPage from './pages/AdminManagementPage';

// Dans votre configuration de routes
const routes = [
  // ... vos routes existantes
  
  // Nouvelles routes
  {
    path: '/user-management',
    element: <EnhancedUserManagementPage />,
    protected: true,
    roles: ['admin']
  },
  {
    path: '/student-management',
    element: <EnhancedStudentManagementPage />,
    protected: true,
    roles: ['admin']
  },
  {
    path: '/admin-management',
    element: <AdminManagementPage />,
    protected: true,
    roles: ['admin']
  }
];
```

### Avec React Router v6

```jsx
import { BrowserRouter, Routes, Route } from 'react-router-dom';
import EnhancedUserManagementPage from './pages/EnhancedUserManagementPage';
import EnhancedStudentManagementPage from './pages/EnhancedStudentManagementPage';
import AdminManagementPage from './pages/AdminManagementPage';
import ProtectedRoute from './components/ProtectedRoute';

function App() {
  return (
    <BrowserRouter>
      <Routes>
        {/* Vos routes existantes */}
        
        {/* Nouvelles routes protégées */}
        <Route 
          path="/user-management" 
          element={
            <ProtectedRoute requiredRole="admin">
              <EnhancedUserManagementPage />
            </ProtectedRoute>
          } 
        />
        <Route 
          path="/student-management" 
          element={
            <ProtectedRoute requiredRole="admin">
              <EnhancedStudentManagementPage />
            </ProtectedRoute>
          } 
        />
        <Route 
          path="/admin-management" 
          element={
            <ProtectedRoute requiredRole="admin">
              <AdminManagementPage />
            </ProtectedRoute>
          } 
        />
      </Routes>
    </BrowserRouter>
  );
}
```

## 🔧 Étape 3 : Configuration Backend (Optionnel)

### Endpoints Backend Recommandés

Pour profiter de toutes les fonctionnalités, ajoutez ces endpoints au backend :

```java
// backend/auth-service/src/main/java/com/tarl/authservice/controller/UserController.java

@RestController
@RequestMapping("/api/users")
@CrossOrigin(origins = "*")
public class UserController {

    // Opérations en lot
    @PostMapping("/bulk/activate")
    public ResponseEntity<?> bulkActivate(@RequestBody BulkActionRequest request) {
        try {
            userService.bulkActivate(request.getUserIds());
            Map<String, String> response = new HashMap<>();
            response.put("message", request.getUserIds().size() + " utilisateurs activés");
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(Map.of("error", e.getMessage()));
        }
    }

    @PostMapping("/bulk/deactivate")
    public ResponseEntity<?> bulkDeactivate(@RequestBody BulkActionRequest request) {
        try {
            userService.bulkDeactivate(request.getUserIds());
            Map<String, String> response = new HashMap<>();
            response.put("message", request.getUserIds().size() + " utilisateurs désactivés");
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(Map.of("error", e.getMessage()));
        }
    }

    @PostMapping("/bulk/delete")
    public ResponseEntity<?> bulkDelete(@RequestBody BulkActionRequest request) {
        try {
            userService.bulkDelete(request.getUserIds());
            Map<String, String> response = new HashMap<>();
            response.put("message", request.getUserIds().size() + " utilisateurs supprimés");
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(Map.of("error", e.getMessage()));
        }
    }

    // Import/Export
    @PostMapping("/import")
    public ResponseEntity<?> importUsers(
        @RequestParam("file") MultipartFile file,
        @RequestParam(defaultValue = "student") String role
    ) {
        try {
            List<User> importedUsers = userService.importFromFile(file, role);
            Map<String, Object> response = new HashMap<>();
            response.put("message", "Import réussi");
            response.put("count", importedUsers.size());
            response.put("users", importedUsers);
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(Map.of("error", e.getMessage()));
        }
    }

    @GetMapping("/export")
    public ResponseEntity<byte[]> exportUsers(
        @RequestParam(required = false) String format,
        @RequestParam(required = false) String role
    ) {
        try {
            byte[] fileContent = userService.exportUsers(format, role);
            
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_OCTET_STREAM);
            headers.setContentDispositionFormData("attachment", 
                "users_export." + (format != null ? format : "csv"));
            
            return ResponseEntity.ok()
                .headers(headers)
                .body(fileContent);
        } catch (Exception e) {
            return ResponseEntity.badRequest().build();
        }
    }

    // Permissions
    @PutMapping("/{id}/permissions")
    public ResponseEntity<?> updatePermissions(
        @PathVariable Long id,
        @RequestBody Map<String, List<String>> permissions
    ) {
        try {
            User user = userService.updatePermissions(id, permissions);
            return ResponseEntity.ok(user);
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(Map.of("error", e.getMessage()));
        }
    }

    @GetMapping("/{id}/permissions")
    public ResponseEntity<?> getPermissions(@PathVariable Long id) {
        try {
            Map<String, List<String>> permissions = userService.getPermissions(id);
            return ResponseEntity.ok(permissions);
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(Map.of("error", e.getMessage()));
        }
    }

    // Analytics
    @GetMapping("/analytics")
    public ResponseEntity<?> getUserAnalytics(
        @RequestParam(required = false, defaultValue = "week") String timeRange
    ) {
        try {
            Map<String, Object> analytics = userService.getAnalytics(timeRange);
            return ResponseEntity.ok(analytics);
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(Map.of("error", e.getMessage()));
        }
    }
}

// DTO pour les actions en lot
class BulkActionRequest {
    private List<Long> userIds;
    
    public List<Long> getUserIds() { return userIds; }
    public void setUserIds(List<Long> userIds) { this.userIds = userIds; }
}
```

### Service d'Import/Export

```java
// backend/auth-service/src/main/java/com/tarl/authservice/service/UserImportExportService.java

@Service
public class UserImportExportService {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private StudentRepository studentRepository;

    public List<User> importFromFile(MultipartFile file, String role) throws Exception {
        List<User> importedUsers = new ArrayList<>();
        
        // Lire le fichier Excel
        Workbook workbook = WorkbookFactory.create(file.getInputStream());
        Sheet sheet = workbook.getSheetAt(0);
        
        for (int i = 1; i < sheet.getPhysicalNumberOfRows(); i++) { // Skip header
            Row row = sheet.getRow(i);
            
            User user = new User();
            user.setFirstName(getCellValue(row, 0));
            user.setLastName(getCellValue(row, 1));
            user.setEmail(getCellValue(row, 2));
            user.setPassword(getCellValue(row, 3));
            user.setRole(UserRole.valueOf(role.toUpperCase()));
            
            // Sauvegarder l'utilisateur
            user = userRepository.save(user);
            
            // Créer le profil selon le rôle
            if (role.equals("student")) {
                Student student = new Student();
                student.setUserId(user.getId());
                student.setFirstName(user.getFirstName());
                student.setLastName(user.getLastName());
                student.setClassLevel(getCellValue(row, 4));
                student.setSchool(getCellValue(row, 5));
                studentRepository.save(student);
            }
            
            importedUsers.add(user);
        }
        
        workbook.close();
        return importedUsers;
    }

    public byte[] exportUsers(String format, String role) throws Exception {
        List<User> users = role != null 
            ? userRepository.findByRole(UserRole.valueOf(role.toUpperCase()))
            : userRepository.findAll();
        
        if ("excel".equals(format)) {
            return exportToExcel(users);
        } else {
            return exportToCSV(users);
        }
    }

    private byte[] exportToCSV(List<User> users) {
        StringBuilder csv = new StringBuilder();
        csv.append("Nom,Prénom,Email,Rôle,Statut\n");
        
        for (User user : users) {
            csv.append(String.format("%s,%s,%s,%s,%s\n",
                user.getLastName(),
                user.getFirstName(),
                user.getEmail(),
                user.getRole(),
                user.getIsActive() ? "Actif" : "Inactif"
            ));
        }
        
        return csv.toString().getBytes(StandardCharsets.UTF_8);
    }

    private byte[] exportToExcel(List<User> users) throws Exception {
        Workbook workbook = new XSSFWorkbook();
        Sheet sheet = workbook.createSheet("Utilisateurs");
        
        // Header
        Row headerRow = sheet.createRow(0);
        headerRow.createCell(0).setCellValue("Nom");
        headerRow.createCell(1).setCellValue("Prénom");
        headerRow.createCell(2).setCellValue("Email");
        headerRow.createCell(3).setCellValue("Rôle");
        headerRow.createCell(4).setCellValue("Statut");
        
        // Data
        int rowNum = 1;
        for (User user : users) {
            Row row = sheet.createRow(rowNum++);
            row.createCell(0).setCellValue(user.getLastName());
            row.createCell(1).setCellValue(user.getFirstName());
            row.createCell(2).setCellValue(user.getEmail());
            row.createCell(3).setCellValue(user.getRole().toString());
            row.createCell(4).setCellValue(user.getIsActive() ? "Actif" : "Inactif");
        }
        
        ByteArrayOutputStream outputStream = new ByteArrayOutputStream();
        workbook.write(outputStream);
        workbook.close();
        
        return outputStream.toByteArray();
    }

    private String getCellValue(Row row, int cellIndex) {
        Cell cell = row.getCell(cellIndex);
        if (cell == null) return "";
        
        switch (cell.getCellType()) {
            case STRING:
                return cell.getStringCellValue();
            case NUMERIC:
                return String.valueOf((int) cell.getNumericCellValue());
            default:
                return "";
        }
    }
}
```

### Dépendances Maven

Ajoutez à votre `pom.xml` :

```xml
<dependency>
    <groupId>org.apache.poi</groupId>
    <artifactId>poi</artifactId>
    <version>5.2.3</version>
</dependency>
<dependency>
    <groupId>org.apache.poi</groupId>
    <artifactId>poi-ooxml</artifactId>
    <version>5.2.3</version>
</dependency>
```

## 🎯 Étape 4 : Mise à Jour de la Navigation

### Ajout des Liens dans le Menu

```jsx
// components/Navbar.jsx ou votre composant de navigation

const navigationItems = [
  // ... items existants
  
  // Nouveaux items
  {
    name: 'Gestion des Utilisateurs',
    path: '/user-management',
    icon: '👥',
    roles: ['admin']
  },
  {
    name: 'Gestion des Élèves',
    path: '/student-management',
    icon: '🎓',
    roles: ['admin', 'teacher']
  },
  {
    name: 'Gestion des Administrateurs',
    path: '/admin-management',
    icon: '👑',
    roles: ['admin']
  }
];
```

## 🎨 Étape 5 : Personnalisation (Optionnel)

### Couleurs et Thème

Vous pouvez personnaliser les couleurs dans `tailwind.config.js` :

```js
module.exports = {
  theme: {
    extend: {
      colors: {
        // Vos couleurs personnalisées
        'primary': '#3B82F6',
        'secondary': '#8B5CF6',
        'success': '#10B981',
        'danger': '#EF4444',
        'warning': '#F59E0B',
      }
    }
  }
}
```

### Traductions

Pour ajouter des traductions, créez un fichier de langue :

```jsx
// i18n/fr.js
export const translations = {
  user_management: {
    title: 'Gestion des Utilisateurs',
    create_button: 'Créer un Utilisateur',
    search_placeholder: 'Rechercher...',
    // ... autres traductions
  }
};
```

## ✅ Étape 6 : Test

### Liste de Vérification

- [ ] Les nouvelles pages s'affichent correctement
- [ ] La navigation fonctionne
- [ ] Les composants UI sont visibles
- [ ] L'import/export fonctionne
- [ ] Les opérations en lot fonctionnent
- [ ] Les permissions sont correctement gérées
- [ ] Le design est responsive

### Tests Manuels

1. **Page de Gestion des Utilisateurs**
   - Accédez à `/user-management`
   - Testez la recherche
   - Créez un utilisateur
   - Testez les filtres

2. **Page de Gestion des Élèves**
   - Accédez à `/student-management`
   - Testez l'import d'un fichier CSV
   - Testez l'export
   - Vérifiez les analytics

3. **Page de Gestion des Administrateurs**
   - Accédez à `/admin-management`
   - Créez un administrateur
   - Modifiez ses permissions
   - Vérifiez les rôles prédéfinis

## 🐛 Résolution de Problèmes Communs

### Erreur: "Cannot find module 'xlsx'"

```bash
cd frontend
npm install xlsx
```

### Erreur: "Failed to fetch"

Vérifiez que :
1. Le backend est démarré
2. L'URL de l'API est correcte dans `env.js`
3. CORS est activé sur le backend

### Composants UI ne s'affichent pas

Vérifiez l'import :
```jsx
import { Card, Button } from '../components/ui';
// Pas
import Card from '../components/ui/Card';
```

### Permissions ne fonctionnent pas

Attendez l'implémentation backend ou utilisez le mode simulation :
```jsx
// Mode simulation pour développement
const SIMULATION_MODE = true;

if (SIMULATION_MODE) {
  console.log('Action simulée:', action);
  return;
}
```

## 📚 Ressources Supplémentaires

- **Documentation des composants** : Voir `AMELIORATIONS_GESTION_UTILISATEURS.md`
- **Exemples de code** : Consultez les fichiers dans `frontend/src/pages/`
- **Support** : Ouvrez une issue sur GitHub

## 🎉 C'est Terminé !

Votre système de gestion des utilisateurs est maintenant opérationnel avec :
- ✅ Dashboard interactif
- ✅ Gestion avancée des élèves
- ✅ Système de permissions
- ✅ Import/Export
- ✅ Opérations en lot

Félicitations ! 🎊

---

**Besoin d'aide ?** Consultez la documentation complète dans `AMELIORATIONS_GESTION_UTILISATEURS.md`

