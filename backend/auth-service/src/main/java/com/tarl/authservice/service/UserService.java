package com.tarl.authservice.service;

import com.tarl.authservice.dto.UpdateProfileRequest;
import com.tarl.authservice.dto.UpdateUserRequest;
import com.tarl.authservice.dto.UserProfileDto;
import com.tarl.authservice.dto.UserWithProfileDto;
import com.tarl.authservice.entity.User;
import com.tarl.authservice.entity.Student;
import com.tarl.authservice.entity.Teacher;
import com.tarl.authservice.entity.Admin;
import com.tarl.authservice.repository.UserRepository;
import com.tarl.authservice.repository.StudentRepository;
import com.tarl.authservice.repository.TeacherRepository;
import com.tarl.authservice.repository.AdminRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
public class UserService {

    @Autowired
    private UserRepository userRepository;
    
    @Autowired
    private StudentRepository studentRepository;
    
    @Autowired
    private TeacherRepository teacherRepository;
    
    @Autowired
    private AdminRepository adminRepository;

    public UserProfileDto getUserProfile(Long userId) throws Exception {
        Optional<User> userOptional = userRepository.findById(userId);

        if (userOptional.isEmpty()) {
            throw new Exception("User not found");
        }

        User user = userOptional.get();
        return new UserProfileDto(user.getId(), user.getEmail(), null,
                null, user.getRole().name(), null, null, 
                user.getCreatedAt().atZone(java.time.ZoneId.systemDefault()), 
                user.getUpdatedAt().atZone(java.time.ZoneId.systemDefault()));
    }

    public UserProfileDto updateUserProfile(Long userId, UpdateProfileRequest updateProfileRequest) throws Exception {
        Optional<User> userOptional = userRepository.findById(userId);

        if (userOptional.isEmpty()) {
            throw new Exception("User not found");
        }

        User user = userOptional.get();
        user.setEmail(updateProfileRequest.getEmail());
        user.setUpdatedAt(LocalDateTime.now());

        User updatedUser = userRepository.save(user);

        return new UserProfileDto(updatedUser.getId(), updatedUser.getEmail(), null,
                null, updatedUser.getRole().name(), null, null,
                updatedUser.getCreatedAt().atZone(java.time.ZoneId.systemDefault()), 
                updatedUser.getUpdatedAt().atZone(java.time.ZoneId.systemDefault()));
    }

    public List<UserProfileDto> getAllStudents() {
        List<User> students = userRepository.findByRole(User.UserRole.STUDENT);
        return students.stream()
                .map(user -> new UserProfileDto(user.getId(), user.getEmail(), null,
                        null, user.getRole().name(), null, null,
                        user.getCreatedAt().atZone(java.time.ZoneId.systemDefault()), 
                        user.getUpdatedAt().atZone(java.time.ZoneId.systemDefault())))
                .collect(Collectors.toList());
    }


    public List<UserProfileDto> getAllUsers() {
        List<User> users = userRepository.findAll();
        return users.stream()
                .map(user -> new UserProfileDto(user.getId(), user.getEmail(), null,
                        null, user.getRole().name(), null, null,
                        user.getCreatedAt().atZone(java.time.ZoneId.systemDefault()), 
                        user.getUpdatedAt().atZone(java.time.ZoneId.systemDefault())))
                .collect(Collectors.toList());
    }

    public void deleteUser(Long id) {
        User user = userRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Utilisateur non trouvé avec l'ID: " + id));
        userRepository.delete(user);
    }

    public UserProfileDto updateUserPublic(Long id, Map<String, Object> updateRequest) {
        User user = userRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Utilisateur non trouvé avec l'ID: " + id));

        // Mettre à jour les champs fournis
        // Les champs de profil sont maintenant dans les tables spécialisées
        if (updateRequest.containsKey("email")) {
            user.setEmail((String) updateRequest.get("email"));
        }
        // Les champs de profil sont maintenant dans les tables spécialisées

        user.setUpdatedAt(LocalDateTime.now());
        User updatedUser = userRepository.save(user);

        return new UserProfileDto(updatedUser.getId(), updatedUser.getEmail(), null,
                null, updatedUser.getRole().name(), null, null,
                updatedUser.getCreatedAt().atZone(java.time.ZoneId.systemDefault()), 
                updatedUser.getUpdatedAt().atZone(java.time.ZoneId.systemDefault()));
    }

    /**
     * Mise à jour complète d'un utilisateur avec son profil
     */
    public UserWithProfileDto updateUserComplete(Long id, UpdateUserRequest updateRequest) {
        // 1. Récupérer l'utilisateur
        User user = userRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Utilisateur non trouvé avec l'ID: " + id));

        // 2. Mettre à jour les champs de User
        if (updateRequest.getEmail() != null && !updateRequest.getEmail().isEmpty()) {
            user.setEmail(updateRequest.getEmail());
        }
        
        if (updateRequest.getPassword() != null && !updateRequest.getPassword().isEmpty()) {
            // Le mot de passe devrait être hashé avant d'être stocké
            // Mais selon la mémoire, on utilise PlainText pour les étudiants TARL
            user.setPassword(updateRequest.getPassword());
        }
        
        if (updateRequest.getIsActive() != null) {
            user.setIsActive(updateRequest.getIsActive());
        }
        
        user.setUpdatedAt(LocalDateTime.now());
        User updatedUser = userRepository.save(user);

        // 3. Mettre à jour le profil selon le rôle
        switch (user.getRole()) {
            case STUDENT:
                Student student = studentRepository.findByUserId(user.getId())
                        .orElseThrow(() -> new RuntimeException("Profil étudiant non trouvé"));
                updateStudentProfile(student, updateRequest);
                Student updatedStudent = studentRepository.save(student);
                return new UserWithProfileDto(updatedUser, updatedStudent);
                
            case TEACHER:
                Teacher teacher = teacherRepository.findByUserId(user.getId())
                        .orElseThrow(() -> new RuntimeException("Profil enseignant non trouvé"));
                updateTeacherProfile(teacher, updateRequest);
                Teacher updatedTeacher = teacherRepository.save(teacher);
                return new UserWithProfileDto(updatedUser, updatedTeacher);
                
            case ADMIN:
                Admin admin = adminRepository.findByUserId(user.getId())
                        .orElseThrow(() -> new RuntimeException("Profil administrateur non trouvé"));
                updateAdminProfile(admin, updateRequest);
                Admin updatedAdmin = adminRepository.save(admin);
                return new UserWithProfileDto(updatedUser, updatedAdmin);
                
            default:
                return new UserWithProfileDto(updatedUser);
        }
    }

    /**
     * Mettre à jour les champs spécifiques d'un étudiant
     */
    private void updateStudentProfile(Student student, UpdateUserRequest request) {
        if (request.getFirstName() != null && !request.getFirstName().isEmpty()) {
            student.setFirstName(request.getFirstName());
        }
        
        if (request.getLastName() != null && !request.getLastName().isEmpty()) {
            student.setLastName(request.getLastName());
        }
        
        if (request.getDateOfBirth() != null) {
            student.setDateOfBirth(request.getDateOfBirth());
        }
        
        if (request.getClassLevel() != null && !request.getClassLevel().isEmpty()) {
            try {
                student.setClassLevel(Student.ClassLevel.valueOf(request.getClassLevel()));
            } catch (IllegalArgumentException e) {
                throw new RuntimeException("Niveau de classe invalide: " + request.getClassLevel());
            }
        }
        
        if (request.getSchool() != null && !request.getSchool().isEmpty()) {
            student.setSchool(request.getSchool());
        }
        
        if (request.getParentPhone() != null) {
            student.setParentPhone(request.getParentPhone());
        }
        
        if (request.getParentEmail() != null) {
            student.setParentEmail(request.getParentEmail());
        }
        
        if (request.getAddress() != null) {
            student.setAddress(request.getAddress());
        }
        
        student.setUpdatedAt(LocalDateTime.now());
    }

    /**
     * Mettre à jour les champs spécifiques d'un enseignant
     */
    private void updateTeacherProfile(Teacher teacher, UpdateUserRequest request) {
        if (request.getFirstName() != null && !request.getFirstName().isEmpty()) {
            teacher.setFirstName(request.getFirstName());
        }
        
        if (request.getLastName() != null && !request.getLastName().isEmpty()) {
            teacher.setLastName(request.getLastName());
        }
        
        if (request.getSubject() != null && !request.getSubject().isEmpty()) {
            teacher.setSubject(request.getSubject());
        }
        
        if (request.getSchool() != null && !request.getSchool().isEmpty()) {
            teacher.setSchool(request.getSchool());
        }
        
        if (request.getPhone() != null) {
            teacher.setPhone(request.getPhone());
        }
        
        if (request.getExperienceYears() != null) {
            teacher.setExperienceYears(request.getExperienceYears());
        }
        
        if (request.getQualifications() != null) {
            teacher.setQualifications(request.getQualifications());
        }
        
        teacher.setUpdatedAt(LocalDateTime.now());
    }

    /**
     * Mettre à jour les champs spécifiques d'un administrateur
     */
    private void updateAdminProfile(Admin admin, UpdateUserRequest request) {
        if (request.getFirstName() != null && !request.getFirstName().isEmpty()) {
            admin.setFirstName(request.getFirstName());
        }
        
        if (request.getLastName() != null && !request.getLastName().isEmpty()) {
            admin.setLastName(request.getLastName());
        }
        
        if (request.getDepartment() != null && !request.getDepartment().isEmpty()) {
            admin.setDepartment(request.getDepartment());
        }
        
        if (request.getAccessLevel() != null && !request.getAccessLevel().isEmpty()) {
            try {
                admin.setAccessLevel(Admin.AccessLevel.valueOf(request.getAccessLevel()));
            } catch (IllegalArgumentException e) {
                throw new RuntimeException("Niveau d'accès invalide: " + request.getAccessLevel());
            }
        }
        
        admin.setUpdatedAt(LocalDateTime.now());
    }

}