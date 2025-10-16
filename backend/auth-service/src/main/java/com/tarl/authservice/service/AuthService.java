package com.tarl.authservice.service;

import com.tarl.authservice.dto.JwtResponse;
import com.tarl.authservice.dto.LoginRequest;
import com.tarl.authservice.dto.RegisterRequest;
import com.tarl.authservice.dto.RegisterRequestExtended;
import com.tarl.authservice.dto.PasswordResetResponse;
import com.tarl.authservice.entity.User;
import com.tarl.authservice.entity.Student;
import com.tarl.authservice.entity.Teacher;
import com.tarl.authservice.entity.Admin;
import com.tarl.authservice.repository.UserRepository;
import com.tarl.authservice.repository.StudentRepository;
import com.tarl.authservice.repository.TeacherRepository;
import com.tarl.authservice.repository.AdminRepository;
import com.tarl.authservice.security.JwtTokenUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.time.ZonedDateTime;
import java.util.Optional;

@Service
public class AuthService {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private StudentRepository studentRepository;

    @Autowired
    private TeacherRepository teacherRepository;

    @Autowired
    private AdminRepository adminRepository;

    @Autowired
    private JwtTokenUtil jwtTokenUtil;

    @Autowired
    private PasswordEncoder passwordEncoder;

    public JwtResponse login(LoginRequest loginRequest) throws Exception {
        Optional<User> userOptional = userRepository.findByEmail(loginRequest.getEmail());

        if (userOptional.isEmpty()) {
            throw new Exception("Email ou mot de passe incorrect");
        }

        User user = userOptional.get();

        // Vérifier si le compte est verrouillé
        if (user.getLockedUntil() != null && user.getLockedUntil().isAfter(ZonedDateTime.now())) {
            throw new Exception("Compte verrouillé. Veuillez réessayer plus tard.");
        }

        if (!passwordEncoder.matches(loginRequest.getPassword(), user.getPassword())) {
            // Incrémenter le compteur de tentatives échouées
            int failedAttempts = user.getFailedLoginAttempts() == null ? 1 : user.getFailedLoginAttempts() + 1;
            user.setFailedLoginAttempts(failedAttempts);

            // Verrouiller le compte après 3 tentatives échouées
            if (failedAttempts >= 3) {
                user.setLockedUntil(ZonedDateTime.now().plusMinutes(30)); // Verrouiller pendant 30 minutes
            }

            userRepository.save(user);
            throw new Exception("Email ou mot de passe incorrect");
        }

        // Réinitialiser les tentatives échouées après une connexion réussie
        user.setFailedLoginAttempts(0);
        user.setLockedUntil(null);

        // Update last login
        user.setLastLogin(ZonedDateTime.now());
        userRepository.save(user);

        // Generate tokens
        String token = jwtTokenUtil.generateAccessToken(user.getEmail(), user.getRole().name(), user.getId());
        String refreshToken = jwtTokenUtil.generateRefreshToken(user.getEmail(), user.getId());

        // Récupérer les informations spécifiques selon le rôle
        Long studentId = null;
        String firstName = null;
        String lastName = null;
        String classLevel = null;
        
        if (user.getRole() == User.UserRole.STUDENT) {
            Optional<com.tarl.authservice.entity.Student> studentOptional = studentRepository.findByUserId(user.getId());
            if (studentOptional.isPresent()) {
                Student student = studentOptional.get();
                studentId = student.getId();
                firstName = student.getFirstName();
                lastName = student.getLastName();
                classLevel = student.getClassLevel() != null ? student.getClassLevel().name() : null;
            }
        } else if (user.getRole() == User.UserRole.ADMIN) {
            Optional<Admin> adminOptional = adminRepository.findByUserId(user.getId());
            if (adminOptional.isPresent()) {
                firstName = adminOptional.get().getFirstName();
                lastName = adminOptional.get().getLastName();
            }
        } else if (user.getRole() == User.UserRole.TEACHER) {
            Optional<Teacher> teacherOptional = teacherRepository.findByUserId(user.getId());
            if (teacherOptional.isPresent()) {
                firstName = teacherOptional.get().getFirstName();
                lastName = teacherOptional.get().getLastName();
            }
        }

        JwtResponse response = new JwtResponse(token, refreshToken, user.getId(), studentId, user.getEmail(),
                firstName, lastName, user.getRole().name());
        response.setClassLevel(classLevel);
        return response;
    }

    public JwtResponse register(RegisterRequest registerRequest) throws Exception {
        // Check if user already exists
        if (userRepository.existsByEmail(registerRequest.getEmail())) {
            throw new Exception("Un utilisateur avec cet email existe déjà");
        }

        // Create new user (authentification uniquement)
        User user = new User();
        user.setEmail(registerRequest.getEmail());
        user.setPassword(passwordEncoder.encode(registerRequest.getPassword()));
        user.setRole(User.UserRole.valueOf(registerRequest.getRole().toUpperCase()));

        User savedUser = userRepository.save(user);

        // Generate tokens
        String token = jwtTokenUtil.generateAccessToken(savedUser.getEmail(), savedUser.getRole().name(), savedUser.getId());
        String refreshToken = jwtTokenUtil.generateRefreshToken(savedUser.getEmail(), savedUser.getId());

        return new JwtResponse(token, refreshToken, savedUser.getId(), savedUser.getEmail(),
                null, null, savedUser.getRole().name());
    }

    public JwtResponse registerExtended(RegisterRequestExtended registerRequest) throws Exception {
        // Check if user already exists
        if (userRepository.existsByEmail(registerRequest.getEmail())) {
            throw new Exception("Un utilisateur avec cet email existe déjà");
        }

        // Create new user (authentification uniquement)
        User user = new User();
        user.setEmail(registerRequest.getEmail());
        user.setPassword(passwordEncoder.encode(registerRequest.getPassword()));
        user.setRole(User.UserRole.valueOf(registerRequest.getRole().toUpperCase()));

        User savedUser = userRepository.save(user);

        // Créer l'entité de profil correspondante selon le rôle
        if (savedUser.getRole() == User.UserRole.STUDENT) {
            Student student = new Student();
            student.setUserId(savedUser.getId());
            student.setFirstName(registerRequest.getFirstName());
            student.setLastName(registerRequest.getLastName());
            student.setDateOfBirth(registerRequest.getDateOfBirth());
            student.setSchool(registerRequest.getSchool() != null ? registerRequest.getSchool() : "École TARL");
            
            // Convertir le classLevel string en enum
            if (registerRequest.getClassLevel() != null) {
                try {
                    student.setClassLevel(Student.ClassLevel.valueOf(registerRequest.getClassLevel().toUpperCase()));
                } catch (IllegalArgumentException e) {
                    throw new Exception("Niveau de classe invalide: " + registerRequest.getClassLevel());
                }
            }
            
            studentRepository.save(student);
        } else if (savedUser.getRole() == User.UserRole.TEACHER) {
            Teacher teacher = new Teacher();
            teacher.setUserId(savedUser.getId());
            teacher.setFirstName(registerRequest.getFirstName());
            teacher.setLastName(registerRequest.getLastName());
            teacher.setSubject(registerRequest.getTeachingSubject() != null ? registerRequest.getTeachingSubject() : "Général");
            teacher.setSchool(registerRequest.getSchool() != null ? registerRequest.getSchool() : "École TARL");
            teacher.setPhone(registerRequest.getPhoneNumber());
            
            teacherRepository.save(teacher);
        } else if (savedUser.getRole() == User.UserRole.ADMIN) {
            Admin admin = new Admin();
            admin.setUserId(savedUser.getId());
            admin.setFirstName(registerRequest.getFirstName());
            admin.setLastName(registerRequest.getLastName());
            admin.setDepartment(registerRequest.getTeachingSubject() != null ? registerRequest.getTeachingSubject() : "IT");
            admin.setAccessLevel(Admin.AccessLevel.SUPER); // Par défaut, accès super pour les nouveaux admins
            
            adminRepository.save(admin);
        }

        // Generate tokens
        String token = jwtTokenUtil.generateAccessToken(savedUser.getEmail(), savedUser.getRole().name(), savedUser.getId());
        String refreshToken = jwtTokenUtil.generateRefreshToken(savedUser.getEmail(), savedUser.getId());

        return new JwtResponse(token, refreshToken, savedUser.getId(), savedUser.getEmail(),
                null, null, savedUser.getRole().name());
    }

    public PasswordResetResponse requestPasswordReset(String email) throws Exception {
        Optional<User> userOptional = userRepository.findByEmail(email);

        if (userOptional.isEmpty()) {
            // Pour des raisons de sécurité, on ne révèle pas si l'email existe ou non
            return new PasswordResetResponse("Si cet email existe, un lien de réinitialisation a été envoyé", true);
        }

        // Dans une vraie application, on enverrait un email avec un token de
        // réinitialisation
        // Ici, on simule simplement l'envoi
        // User user = userOptional.get(); // À utiliser lors de l'implémentation de l'envoi d'email

        return new PasswordResetResponse("Un lien de réinitialisation a été envoyé à votre adresse email", true);
    }

    public PasswordResetResponse resetPassword(String email, String newPassword) throws Exception {
        Optional<User> userOptional = userRepository.findByEmail(email);

        if (userOptional.isEmpty()) {
            throw new Exception("Utilisateur non trouvé");
        }

        User user = userOptional.get();
        user.setPassword(passwordEncoder.encode(newPassword));
        userRepository.save(user);

        return new PasswordResetResponse("Mot de passe réinitialisé avec succès", true);
    }

    public Boolean validateToken(String token) {
        return jwtTokenUtil.validateToken(token);
    }

    public String getEmailFromToken(String token) {
        return jwtTokenUtil.getEmailFromToken(token);
    }

    public String getRoleFromToken(String token) {
        return jwtTokenUtil.getRoleFromToken(token);
    }

    public Long getUserIdFromToken(String token) {
        return jwtTokenUtil.getUserIdFromToken(token);
    }
}