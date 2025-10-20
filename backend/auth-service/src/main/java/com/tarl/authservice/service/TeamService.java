package com.tarl.authservice.service;

import com.tarl.authservice.dto.TeamMemberDTO;
import com.tarl.authservice.dto.TeamResponseDTO;
import com.tarl.authservice.model.LevelTeam;
import com.tarl.authservice.entity.Teacher;
import com.tarl.authservice.entity.User;
import com.tarl.authservice.repository.LevelTeamRepository;
import com.tarl.authservice.repository.TeacherRepository;
import com.tarl.authservice.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

/**
 * Service pour gérer les équipes pédagogiques
 */
@Service
@Slf4j
@RequiredArgsConstructor
public class TeamService {
    
    private final LevelTeamRepository levelTeamRepository;
    private final TeacherRepository teacherRepository;
    private final UserRepository userRepository;
    private final JdbcTemplate jdbcTemplate;
    
    /**
     * Obtenir toutes les équipes
     */
    @Transactional(readOnly = true)
    public List<TeamResponseDTO> getAllTeams() {
        log.info("Récupération de toutes les équipes");
        
        List<LevelTeam> teams = levelTeamRepository.findAll();
        List<TeamResponseDTO> response = new ArrayList<>();
        
        for (LevelTeam team : teams) {
            response.add(buildTeamResponse(team));
        }
        
        return response;
    }
    
    /**
     * Obtenir une équipe par niveau
     */
    @Transactional(readOnly = true)
    public TeamResponseDTO getTeamByLevel(String level) {
        log.info("Récupération de l'équipe pour le niveau: {}", level);
        
        LevelTeam team = levelTeamRepository.findByLevel(level)
            .orElseThrow(() -> new RuntimeException("Équipe non trouvée pour le niveau: " + level));
        
        return buildTeamResponse(team);
    }
    
    /**
     * Obtenir l'équipe d'un enseignant par son teacherId
     */
    @Transactional(readOnly = true)
    public TeamResponseDTO getTeacherTeam(Long teacherId) {
        log.info("Récupération de l'équipe pour l'enseignant ID: {}", teacherId);
        
        LevelTeam team = levelTeamRepository.findByTeacherId(teacherId)
            .orElseThrow(() -> new RuntimeException("Équipe non trouvée pour cet enseignant"));
        
        return buildTeamResponse(team);
    }
    
    /**
     * Obtenir les enseignants d'un élève (basé sur son niveau/classe)
     */
    @Transactional(readOnly = true)
    public List<TeamMemberDTO> getStudentTeachers(Long studentId) {
        log.info("Récupération des enseignants pour l'élève ID: {}", studentId);
        
        // Récupérer le niveau de l'élève via une requête SQL
        String sql = "SELECT s.class_level FROM students s WHERE s.user_id = ?";
        String level;
        try {
            level = jdbcTemplate.queryForObject(sql, String.class, studentId);
            if (level == null) {
                throw new RuntimeException("Niveau de l'élève non trouvé");
            }
        } catch (Exception e) {
            throw new RuntimeException("Niveau de l'élève non trouvé pour l'ID: " + studentId, e);
        }
        
        // Récupérer l'équipe du niveau
        LevelTeam team = levelTeamRepository.findByLevel(level)
            .orElseThrow(() -> new RuntimeException("Équipe non trouvée pour le niveau: " + level));
        
        List<TeamMemberDTO> teachers = new ArrayList<>();
        
        if (team.getMathTeacherId() != null) {
            teachers.add(buildTeacherMember(team.getMathTeacherId()));
        }
        if (team.getFrenchTeacherId() != null) {
            teachers.add(buildTeacherMember(team.getFrenchTeacherId()));
        }
        if (team.getArabicTeacherId() != null) {
            teachers.add(buildTeacherMember(team.getArabicTeacherId()));
        }
        
        return teachers;
    }
    
    /**
     * Mettre à jour une équipe avec validation métier
     */
    @Transactional
    public TeamResponseDTO updateTeam(String level, Long mathTeacherId, Long frenchTeacherId, Long arabicTeacherId) {
        log.info("Mise à jour de l'équipe pour le niveau: {}", level);
        
        // Valider le niveau
        validateLevel(level);
        
        // Récupérer l'équipe existante
        LevelTeam team = levelTeamRepository.findByLevel(level)
            .orElseThrow(() -> new RuntimeException("Équipe non trouvée pour le niveau: " + level));
        
        // Valider et mettre à jour chaque enseignant
        if (mathTeacherId != null) {
            validateTeacher(mathTeacherId, "Mathématiques", level);
            team.setMathTeacherId(mathTeacherId);
        }
        if (frenchTeacherId != null) {
            validateTeacher(frenchTeacherId, "Français", level);
            team.setFrenchTeacherId(frenchTeacherId);
        }
        if (arabicTeacherId != null) {
            validateTeacher(arabicTeacherId, "Arabe", level);
            team.setArabicTeacherId(arabicTeacherId);
        }
        
        // S'assurer qu'au moins un enseignant est assigné
        if (team.getMathTeacherId() == null && 
            team.getFrenchTeacherId() == null && 
            team.getArabicTeacherId() == null) {
            throw new RuntimeException("Une équipe doit avoir au moins un enseignant");
        }
        
        LevelTeam updated = levelTeamRepository.save(team);
        log.info("Équipe mise à jour avec succès pour le niveau: {}", level);
        
        return buildTeamResponse(updated);
    }
    
    /**
     * Valider qu'un niveau est correct
     */
    private void validateLevel(String level) {
        String[] validLevels = {"CE1", "CE2", "CE3", "CE4", "CE5", "CE6"};
        boolean isValid = false;
        for (String validLevel : validLevels) {
            if (validLevel.equals(level)) {
                isValid = true;
                break;
            }
        }
        if (!isValid) {
            throw new RuntimeException("Niveau invalide: " + level + ". Doit être CE1, CE2, CE3, CE4, CE5 ou CE6");
        }
    }
    
    /**
     * Valider qu'un enseignant existe et enseigne la bonne matière
     */
    private void validateTeacher(Long teacherId, String expectedSubject, String level) {
        log.debug("Validation de l'enseignant {} pour la matière {}", teacherId, expectedSubject);
        
        // Vérifier que l'enseignant existe
        Teacher teacher = teacherRepository.findById(teacherId)
            .orElseThrow(() -> new RuntimeException("Enseignant non trouvé avec l'ID: " + teacherId));
        
        // Vérifier que l'enseignant est actif
        User user = userRepository.findById(teacher.getUserId())
            .orElseThrow(() -> new RuntimeException("Utilisateur non trouvé pour l'enseignant: " + teacherId));
        
        if (user.getIsActive() == null || !user.getIsActive()) {
            throw new RuntimeException("L'enseignant " + teacher.getFirstName() + " " + teacher.getLastName() + " n'est pas actif");
        }
        
        // Vérifier que la matière correspond
        if (!expectedSubject.equals(teacher.getSubject())) {
            throw new RuntimeException(
                "L'enseignant " + teacher.getFirstName() + " " + teacher.getLastName() + 
                " enseigne " + teacher.getSubject() + ", pas " + expectedSubject
            );
        }
        
        // Vérifier que l'enseignant n'est pas déjà dans une autre équipe du même niveau
        Optional<LevelTeam> existingTeam = levelTeamRepository.findByTeacherId(teacherId);
        if (existingTeam.isPresent() && !existingTeam.get().getLevel().equals(level)) {
            throw new RuntimeException(
                "L'enseignant " + teacher.getFirstName() + " " + teacher.getLastName() + 
                " est déjà affecté à l'équipe " + existingTeam.get().getLevel()
            );
        }
        
        log.debug("Validation réussie pour l'enseignant {}", teacherId);
    }
    
    /**
     * Construire la réponse complète pour une équipe
     */
    private TeamResponseDTO buildTeamResponse(LevelTeam team) {
        // Récupérer les membres de l'équipe
        TeamMemberDTO mathTeacher = team.getMathTeacherId() != null 
            ? buildTeacherMember(team.getMathTeacherId()) 
            : null;
        TeamMemberDTO frenchTeacher = team.getFrenchTeacherId() != null 
            ? buildTeacherMember(team.getFrenchTeacherId()) 
            : null;
        TeamMemberDTO arabicTeacher = team.getArabicTeacherId() != null 
            ? buildTeacherMember(team.getArabicTeacherId()) 
            : null;
        
        // Récupérer les statistiques (nombre de classes et élèves)
        String sql = "SELECT COUNT(DISTINCT c.id) as class_count, COUNT(DISTINCT s.id) as student_count " +
                     "FROM classes c LEFT JOIN students s ON c.level = s.class_level WHERE c.level = ?";
        
        var stats = jdbcTemplate.queryForMap(sql, team.getLevel());
        Integer numberOfClasses = ((Number) stats.get("class_count")).intValue();
        Integer numberOfStudents = ((Number) stats.get("student_count")).intValue();
        
        // Récupérer les noms des classes
        String classSql = "SELECT class_name FROM classes WHERE level = ? ORDER BY group_number";
        List<String> classNames = jdbcTemplate.queryForList(classSql, String.class, team.getLevel());
        
        return TeamResponseDTO.builder()
            .id(team.getId())
            .level(team.getLevel())
            .academicYear(team.getAcademicYear())
            .mathTeacher(mathTeacher)
            .frenchTeacher(frenchTeacher)
            .arabicTeacher(arabicTeacher)
            .numberOfClasses(numberOfClasses)
            .numberOfStudents(numberOfStudents)
            .classNames(classNames)
            .createdAt(team.getCreatedAt() != null ? team.getCreatedAt().toString() : null)
            .updatedAt(team.getUpdatedAt() != null ? team.getUpdatedAt().toString() : null)
            .build();
    }
    
    /**
     * Construire un membre de l'équipe à partir d'un teacherId
     */
    private TeamMemberDTO buildTeacherMember(Long teacherId) {
        Teacher teacher = teacherRepository.findById(teacherId)
            .orElseThrow(() -> new RuntimeException("Enseignant non trouvé: " + teacherId));
        
        User user = userRepository.findById(teacher.getUserId())
            .orElse(null);
        
        return TeamMemberDTO.builder()
            .id(teacher.getId())
            .userId(teacher.getUserId())
            .firstName(teacher.getFirstName())
            .lastName(teacher.getLastName())
            .fullName(teacher.getFirstName() + " " + teacher.getLastName())
            .email(user != null ? user.getEmail() : null)
            .subject(teacher.getSubject())
            .phone(teacher.getPhone())
            .experienceYears(teacher.getExperienceYears())
            .build();
    }
}

