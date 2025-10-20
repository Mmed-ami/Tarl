package com.tarl.authservice.controller;

import com.tarl.authservice.entity.User;
import com.tarl.authservice.entity.Student;
import com.tarl.authservice.entity.Teacher;
import com.tarl.authservice.entity.Admin;
import com.tarl.authservice.repository.UserRepository;
import com.tarl.authservice.repository.StudentRepository;
import com.tarl.authservice.repository.TeacherRepository;
import com.tarl.authservice.repository.AdminRepository;
import com.tarl.authservice.entity.SystemLog;
import com.tarl.authservice.repository.SystemLogRepository;
import com.tarl.authservice.dto.UserWithProfileDto;
import com.tarl.authservice.dto.UpdateUserRequest;
import com.tarl.authservice.dto.BulkUserCreateRequest;
import com.tarl.authservice.dto.BulkCreateResponse;
import com.tarl.authservice.dto.BulkUpdateLevelRequest;
import com.tarl.authservice.service.UserService;
import com.tarl.authservice.service.ExcelImportExportService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Note: CORS est géré par le Gateway
 */
@RestController
@RequestMapping("/api/users")
public class UserController {

    private static final Logger log = LoggerFactory.getLogger(UserController.class);

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private StudentRepository studentRepository;

    @Autowired
    private TeacherRepository teacherRepository;

    @Autowired
    private AdminRepository adminRepository;

    @Autowired
    private SystemLogRepository systemLogRepository;
    
    @Autowired
    private UserService userService;
    
    @Autowired
    private ExcelImportExportService excelImportExportService;

    // Endpoint pour récupérer tous les utilisateurs avec leurs profils
    @GetMapping("/public/all")
    public ResponseEntity<?> getAllUsers() {
        try {
            List<User> users = userRepository.findAll();
            List<UserWithProfileDto> usersWithProfiles = new java.util.ArrayList<>();
            
            for (User user : users) {
                UserWithProfileDto userDto = null;
                
                switch (user.getRole()) {
                    case STUDENT:
                        Student student = studentRepository.findByUserId(user.getId()).orElse(null);
                        userDto = new UserWithProfileDto(user, student);
                        break;
                    case TEACHER:
                        Teacher teacher = teacherRepository.findByUserId(user.getId()).orElse(null);
                        userDto = new UserWithProfileDto(user, teacher);
                        break;
                    case ADMIN:
                        Admin admin = adminRepository.findByUserId(user.getId()).orElse(null);
                        userDto = new UserWithProfileDto(user, admin);
                        break;
                    default:
                        userDto = new UserWithProfileDto(user);
                        break;
                }
                
                usersWithProfiles.add(userDto);
            }
            
            return ResponseEntity.ok(usersWithProfiles);
        } catch (Exception e) {
            Map<String, String> errorResponse = new HashMap<>();
            errorResponse.put("error", "Erreur lors de la récupération des utilisateurs: " + e.getMessage());
            return ResponseEntity.status(500).body(errorResponse);
        }
    }

    // Endpoint pour mettre à jour un utilisateur et son profil
    @PutMapping("/public/{id}")
    public ResponseEntity<?> updateUser(@PathVariable Long id, @RequestBody UpdateUserRequest updateRequest) {
        try {
            UserWithProfileDto updatedUser = userService.updateUserComplete(id, updateRequest);
            
            Map<String, Object> response = new HashMap<>();
            response.put("message", "Utilisateur mis à jour avec succès");
            response.put("user", updatedUser);
            return ResponseEntity.ok(response);
        } catch (RuntimeException e) {
            Map<String, String> errorResponse = new HashMap<>();
            errorResponse.put("error", e.getMessage());
            return ResponseEntity.status(404).body(errorResponse);
        } catch (Exception e) {
            Map<String, String> errorResponse = new HashMap<>();
            errorResponse.put("error", "Erreur lors de la mise à jour de l'utilisateur: " + e.getMessage());
            return ResponseEntity.status(500).body(errorResponse);
        }
    }

    // Endpoint pour supprimer un utilisateur
    @DeleteMapping("/public/{id}")
    public ResponseEntity<?> deleteUser(@PathVariable Long id) {
        try {
            User user = userRepository.findById(id)
                    .orElseThrow(() -> new RuntimeException("Utilisateur non trouvé avec l'ID: " + id));
            
            // La suppression en cascade est gérée par la base de données (ON DELETE CASCADE)
            // Les profils student/teacher/admin seront automatiquement supprimés
            userRepository.delete(user);
            
            Map<String, String> response = new HashMap<>();
            response.put("message", "Utilisateur supprimé avec succès");
            return ResponseEntity.ok(response);
        } catch (RuntimeException e) {
            Map<String, String> errorResponse = new HashMap<>();
            errorResponse.put("error", e.getMessage());
            return ResponseEntity.status(404).body(errorResponse);
        } catch (Exception e) {
            Map<String, String> errorResponse = new HashMap<>();
            errorResponse.put("error", "Erreur lors de la suppression de l'utilisateur: " + e.getMessage());
            return ResponseEntity.status(500).body(errorResponse);
        }
    }

    // Endpoint pour récupérer les logs système
    @GetMapping("/public/logs")
    public ResponseEntity<?> getSystemLogs(
            @RequestParam(defaultValue = "50") int limit,
            @RequestParam(required = false) String level,
            @RequestParam(required = false) String service,
            @RequestParam(required = false) String search) {
        try {
            List<SystemLog> logs;
            
            if (level != null && !level.isEmpty()) {
                logs = systemLogRepository.findByLevelOrderByTimestampDesc(level, limit);
            } else if (service != null && !service.isEmpty()) {
                logs = systemLogRepository.findByServiceOrderByTimestampDesc(service, limit);
            } else if (search != null && !search.isEmpty()) {
                logs = systemLogRepository.findByMessageContainingIgnoreCase("%" + search + "%", limit);
            } else {
                logs = systemLogRepository.findTopNByOrderByTimestampDesc(limit);
            }
            
            Map<String, Object> response = new HashMap<>();
            response.put("logs", logs);
            response.put("total", logs.size());
            response.put("limit", limit);
            response.put("filters", Map.of(
                "level", level != null ? level : "",
                "service", service != null ? service : "",
                "search", search != null ? search : ""
            ));
            
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            Map<String, String> errorResponse = new HashMap<>();
            errorResponse.put("error", "Erreur lors de la récupération des logs: " + e.getMessage());
            return ResponseEntity.status(500).body(errorResponse);
        }
    }
    
    // ========== ENDPOINTS IMPORT/EXPORT ==========
    
    /**
     * Importer des utilisateurs depuis un fichier Excel ou CSV
     */
    @PostMapping("/public/import")
    public ResponseEntity<?> importUsers(
            @RequestParam("file") MultipartFile file,
            @RequestParam(defaultValue = "excel") String format) {
        try {
            if (file.isEmpty()) {
                return ResponseEntity.badRequest().body(Map.of("error", "Le fichier est vide"));
            }
            
            List<User> importedUsers;
            
            if ("csv".equalsIgnoreCase(format)) {
                importedUsers = excelImportExportService.importFromCSV(file);
            } else {
                importedUsers = excelImportExportService.importFromExcel(file);
            }
            
            Map<String, Object> response = new HashMap<>();
            response.put("message", "Import réussi");
            response.put("count", importedUsers.size());
            response.put("users", importedUsers.stream()
                    .map(u -> Map.of(
                        "id", u.getId(),
                        "email", u.getEmail(),
                        "role", u.getRole().name()
                    ))
                    .toList());
            
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            Map<String, String> errorResponse = new HashMap<>();
            errorResponse.put("error", "Erreur lors de l'import: " + e.getMessage());
            log.error("Erreur lors de l'import des utilisateurs", e);
            return ResponseEntity.status(500).body(errorResponse);
        }
    }
    
    /**
     * Exporter des utilisateurs vers Excel ou CSV
     */
    @GetMapping("/public/export")
    public ResponseEntity<?> exportUsers(
            @RequestParam(defaultValue = "excel") String format,
            @RequestParam(required = false) String role) {
        try {
            List<User> users;
            
            if (role != null && !role.isEmpty()) {
                users = userRepository.findByRole(User.UserRole.valueOf(role.toUpperCase()));
            } else {
                users = userRepository.findAll();
            }
            
            byte[] fileContent;
            String filename;
            String contentType;
            
            if ("csv".equalsIgnoreCase(format)) {
                fileContent = excelImportExportService.exportToCSV(users);
                filename = "utilisateurs_" + System.currentTimeMillis() + ".csv";
                contentType = "text/csv";
            } else {
                fileContent = excelImportExportService.exportToExcel(users);
                filename = "utilisateurs_" + System.currentTimeMillis() + ".xlsx";
                contentType = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
            }
            
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.parseMediaType(contentType));
            headers.setContentDispositionFormData("attachment", filename);
            headers.setContentLength(fileContent.length);
            
            return ResponseEntity.ok()
                    .headers(headers)
                    .body(fileContent);
                    
        } catch (Exception e) {
            Map<String, String> errorResponse = new HashMap<>();
            errorResponse.put("error", "Erreur lors de l'export: " + e.getMessage());
            log.error("Erreur lors de l'export des utilisateurs", e);
            return ResponseEntity.status(500).body(errorResponse);
        }
    }
    
    /**
     * Télécharger un template Excel pour l'import
     */
    @GetMapping("/public/template")
    public ResponseEntity<?> downloadTemplate(
            @RequestParam(defaultValue = "STUDENT") String role) {
        try {
            byte[] template = excelImportExportService.createImportTemplate(role);
            
            String filename = "template_import_" + role.toLowerCase() + ".xlsx";
            
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.parseMediaType(
                "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"));
            headers.setContentDispositionFormData("attachment", filename);
            headers.setContentLength(template.length);
            
            return ResponseEntity.ok()
                    .headers(headers)
                    .body(template);
                    
        } catch (Exception e) {
            Map<String, String> errorResponse = new HashMap<>();
            errorResponse.put("error", "Erreur lors de la création du template: " + e.getMessage());
            return ResponseEntity.status(500).body(errorResponse);
        }
    }
    
    // ========== NOUVEAUX ENDPOINTS POUR AMÉLIORATIONS DASHBOARD ==========
    
    /**
     * 🆕 Réinitialiser le mot de passe d'un utilisateur
     * Format: nom2025! (nom de famille en minuscules + "2025!")
     */
    @PostMapping("/public/reset-password/{id}")
    public ResponseEntity<?> resetPassword(@PathVariable Long id) {
        try {
            User user = userRepository.findById(id)
                    .orElseThrow(() -> new RuntimeException("Utilisateur non trouvé avec l'ID: " + id));
            
            // Récupérer le nom de famille depuis le profil selon le rôle
            String lastName = null;
            
            if (user.getRole() == User.UserRole.STUDENT) {
                Student student = studentRepository.findByUserId(id)
                        .orElseThrow(() -> new RuntimeException("Profil étudiant non trouvé"));
                lastName = student.getLastName();
            } else if (user.getRole() == User.UserRole.TEACHER) {
                Teacher teacher = teacherRepository.findByUserId(id)
                        .orElseThrow(() -> new RuntimeException("Profil enseignant non trouvé"));
                lastName = teacher.getLastName();
            } else if (user.getRole() == User.UserRole.ADMIN) {
                Admin admin = adminRepository.findByUserId(id)
                        .orElseThrow(() -> new RuntimeException("Profil admin non trouvé"));
                lastName = admin.getLastName();
            }
            
            if (lastName == null) {
                throw new RuntimeException("Impossible de récupérer le nom de famille");
            }
            
            // Générer le nouveau mot de passe: nom2025!
            String lastNameClean = lastName.toLowerCase().replaceAll("\\s+", "");
            String newPassword = lastNameClean + "2025!";
            
            // Mettre à jour le mot de passe (PlainText - pas de hashage)
            user.setPassword(newPassword);
            userRepository.save(user);
            
            // Log de l'action
            log.info("Mot de passe réinitialisé pour l'utilisateur: {} (ID: {})", user.getEmail(), id);
            
            Map<String, Object> response = new HashMap<>();
            response.put("success", true);
            response.put("message", "Mot de passe réinitialisé avec succès");
            response.put("newPassword", newPassword);
            response.put("userId", id);
            
            return ResponseEntity.ok(response);
            
        } catch (RuntimeException e) {
            Map<String, String> errorResponse = new HashMap<>();
            errorResponse.put("error", e.getMessage());
            return ResponseEntity.status(404).body(errorResponse);
        } catch (Exception e) {
            log.error("Erreur lors de la réinitialisation du mot de passe", e);
            Map<String, String> errorResponse = new HashMap<>();
            errorResponse.put("error", "Erreur lors de la réinitialisation du mot de passe: " + e.getMessage());
            return ResponseEntity.status(500).body(errorResponse);
        }
    }
    
    /**
     * 🆕 Créer plusieurs utilisateurs en masse
     * Utilisé pour l'import CSV depuis le frontend
     */
    @PostMapping("/public/bulk-create")
    public ResponseEntity<?> bulkCreateUsers(@RequestBody BulkUserCreateRequest request) {
        int created = 0;
        int failed = 0;
        List<BulkCreateResponse.ErrorDetail> errors = new java.util.ArrayList<>();
        
        log.info("Début de la création en masse de {} utilisateurs", request.getUsers().size());
        
        for (int i = 0; i < request.getUsers().size(); i++) {
            BulkUserCreateRequest.UserCreateDto userDto = request.getUsers().get(i);
            
            try {
                // Validation email
                if (userDto.getEmail() == null || !userDto.getEmail().endsWith("@tarl.ma")) {
                    throw new IllegalArgumentException("L'email doit se terminer par @tarl.ma");
                }
                
                // Validation email enseignant
                if ("TEACHER".equalsIgnoreCase(userDto.getRole()) && 
                    !userDto.getEmail().contains("-enseignant")) {
                    throw new IllegalArgumentException("L'email des enseignants doit contenir '-enseignant'");
                }
                
                // Vérifier si l'email existe déjà
                if (userRepository.findByEmail(userDto.getEmail()).isPresent()) {
                    throw new IllegalArgumentException("Un utilisateur avec cet email existe déjà");
                }
                
                // Créer l'utilisateur (User n'a que email, password, role)
                User user = new User();
                user.setEmail(userDto.getEmail());
                user.setRole(User.UserRole.valueOf(userDto.getRole().toUpperCase()));
                
                // Mot de passe par défaut si non fourni
                String password = userDto.getPassword();
                if (password == null || password.trim().isEmpty()) {
                    String lastName = userDto.getLastName().toLowerCase().replaceAll("\\s+", "");
                    password = lastName + "2025!";
                }
                user.setPassword(password);
                
                // Sauvegarder l'utilisateur pour obtenir l'ID
                User savedUser = userRepository.save(user);
                
                // Créer le profil selon le rôle (les noms sont dans les profils)
                if (savedUser.getRole() == User.UserRole.STUDENT) {
                    Student student = new Student();
                    student.setUserId(savedUser.getId());
                    student.setFirstName(userDto.getFirstName());
                    student.setLastName(userDto.getLastName());
                    
                    // Niveau par défaut si non fourni
                    if (userDto.getClassLevel() != null && !userDto.getClassLevel().isEmpty()) {
                        student.setClassLevel(Student.ClassLevel.valueOf(userDto.getClassLevel()));
                    } else {
                        student.setClassLevel(Student.ClassLevel.CE1); // Par défaut
                    }
                    
                    // Téléphone parent si fourni
                    if (userDto.getPhoneNumber() != null && !userDto.getPhoneNumber().isEmpty()) {
                        student.setParentPhone(userDto.getPhoneNumber());
                    }
                    
                    studentRepository.save(student);
                    
                } else if (savedUser.getRole() == User.UserRole.TEACHER) {
                    Teacher teacher = new Teacher();
                    teacher.setUserId(savedUser.getId());
                    teacher.setFirstName(userDto.getFirstName());
                    teacher.setLastName(userDto.getLastName());
                    
                    if (userDto.getPhoneNumber() != null && !userDto.getPhoneNumber().isEmpty()) {
                        teacher.setPhone(userDto.getPhoneNumber());
                    }
                    
                    teacherRepository.save(teacher);
                    
                } else if (savedUser.getRole() == User.UserRole.ADMIN) {
                    Admin admin = new Admin();
                    admin.setUserId(savedUser.getId());
                    admin.setFirstName(userDto.getFirstName());
                    admin.setLastName(userDto.getLastName());
                    
                    adminRepository.save(admin);
                }
                
                created++;
                log.info("Utilisateur créé avec succès: {}", userDto.getEmail());
                
            } catch (Exception e) {
                failed++;
                errors.add(new BulkCreateResponse.ErrorDetail(i, userDto.getEmail(), e.getMessage()));
                log.error("Erreur lors de la création de l'utilisateur {}: {}", userDto.getEmail(), e.getMessage());
            }
        }
        
        log.info("Import terminé. Créés: {}, Échecs: {}", created, failed);
        
        BulkCreateResponse response = new BulkCreateResponse(
            failed == 0,
            created,
            failed,
            errors
        );
        
        return ResponseEntity.ok(response);
    }
    
    /**
     * 🆕 Mettre à jour le niveau de plusieurs élèves en masse
     */
    @PutMapping("/public/bulk-update-level")
    public ResponseEntity<?> bulkUpdateLevel(@RequestBody BulkUpdateLevelRequest request) {
        int updated = 0;
        int failed = 0;
        List<String> errors = new java.util.ArrayList<>();
        
        log.info("Début de la mise à jour en masse du niveau pour {} utilisateurs", request.getUserIds().size());
        
        for (Long userId : request.getUserIds()) {
            try {
                User user = userRepository.findById(userId)
                        .orElseThrow(() -> new RuntimeException("Utilisateur non trouvé avec l'ID: " + userId));
                
                // Vérifier que c'est un étudiant
                if (user.getRole() != User.UserRole.STUDENT) {
                    throw new IllegalArgumentException("L'utilisateur n'est pas un élève");
                }
                
                // Récupérer le profil étudiant
                Student student = studentRepository.findByUserId(userId)
                        .orElseThrow(() -> new RuntimeException("Profil étudiant non trouvé"));
                
                // Mettre à jour le niveau
                student.setClassLevel(Student.ClassLevel.valueOf(request.getClassLevel()));
                studentRepository.save(student);
                
                updated++;
                log.info("Niveau mis à jour pour l'élève {} : {}", user.getEmail(), request.getClassLevel());
                
            } catch (Exception e) {
                failed++;
                errors.add("Utilisateur ID " + userId + ": " + e.getMessage());
                log.error("Erreur lors de la mise à jour du niveau pour l'utilisateur {}: {}", userId, e.getMessage());
            }
        }
        
        log.info("Mise à jour terminée. Modifiés: {}, Échecs: {}", updated, failed);
        
        Map<String, Object> response = new HashMap<>();
        response.put("success", failed == 0);
        response.put("updated", updated);
        response.put("failed", failed);
        if (!errors.isEmpty()) {
            response.put("errors", errors);
        }
        
        return ResponseEntity.ok(response);
    }
}

