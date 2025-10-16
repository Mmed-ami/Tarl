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

@RestController
@RequestMapping("/api/users")
@CrossOrigin(origins = "*")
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
}

