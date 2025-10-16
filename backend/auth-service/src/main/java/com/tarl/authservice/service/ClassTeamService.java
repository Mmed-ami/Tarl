package com.tarl.authservice.service;

import com.tarl.authservice.dto.ClassWithTeamDTO;
import com.tarl.authservice.dto.ClassSummaryDTO;
import com.tarl.authservice.dto.TeamMemberDTO;
import com.tarl.authservice.entity.Class;
import com.tarl.authservice.entity.Teacher;
import com.tarl.authservice.entity.User;
import com.tarl.authservice.model.LevelTeam;
import com.tarl.authservice.repository.ClassRepository;
import com.tarl.authservice.repository.LevelTeamRepository;
import com.tarl.authservice.repository.TeacherRepository;
import com.tarl.authservice.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Service pour gérer les classes avec leurs équipes pédagogiques
 */
@Service
@Slf4j
@RequiredArgsConstructor
public class ClassTeamService {
    
    private final ClassRepository classRepository;
    private final LevelTeamRepository levelTeamRepository;
    private final TeacherRepository teacherRepository;
    private final UserRepository userRepository;
    private final JdbcTemplate jdbcTemplate;
    
    /**
     * Obtenir toutes les classes avec leurs enseignants
     */
    @Transactional(readOnly = true)
    public List<ClassSummaryDTO> getAllClasses() {
        log.info("Récupération de toutes les classes");
        
        String sql = "SELECT * FROM view_classes_summary ORDER BY level, class_name";
        
        return jdbcTemplate.query(sql, (rs, rowNum) -> {
            return ClassSummaryDTO.builder()
                .className(rs.getString("class_name"))
                .level(rs.getString("level"))
                .nbEleves(rs.getInt("nb_eleves"))
                .maxStudents(rs.getInt("max_students"))
                .profMaths(rs.getString("prof_maths"))
                .profFrancais(rs.getString("prof_francais"))
                .profArabe(rs.getString("prof_arabe"))
                .build();
        });
    }
    
    /**
     * Obtenir une classe par son ID avec son équipe
     */
    @Transactional(readOnly = true)
    public ClassWithTeamDTO getClassById(Long classId) {
        log.info("Récupération de la classe ID: {}", classId);
        
        Class classEntity = classRepository.findById(classId)
            .orElseThrow(() -> new RuntimeException("Classe non trouvée: " + classId));
        
        return buildClassWithTeam(classEntity);
    }
    
    /**
     * Obtenir une classe par son nom
     */
    @Transactional(readOnly = true)
    public ClassWithTeamDTO getClassByName(String className) {
        log.info("Récupération de la classe: {}", className);
        
        Class classEntity = classRepository.findByClassName(className)
            .orElseThrow(() -> new RuntimeException("Classe non trouvée: " + className));
        
        return buildClassWithTeam(classEntity);
    }
    
    /**
     * Obtenir toutes les classes d'un niveau
     */
    @Transactional(readOnly = true)
    public List<ClassSummaryDTO> getClassesByLevel(String level) {
        log.info("Récupération des classes du niveau: {}", level);
        
        String sql = "SELECT * FROM view_classes_summary WHERE level = ? ORDER BY class_name";
        
        return jdbcTemplate.query(sql, (rs, rowNum) -> {
            return ClassSummaryDTO.builder()
                .className(rs.getString("class_name"))
                .level(rs.getString("level"))
                .nbEleves(rs.getInt("nb_eleves"))
                .maxStudents(rs.getInt("max_students"))
                .profMaths(rs.getString("prof_maths"))
                .profFrancais(rs.getString("prof_francais"))
                .profArabe(rs.getString("prof_arabe"))
                .build();
        }, level);
    }
    
    /**
     * Obtenir les enseignants d'une classe
     */
    @Transactional(readOnly = true)
    public Map<String, Object> getClassTeachers(Long classId) {
        log.info("Récupération des enseignants de la classe ID: {}", classId);
        
        Class classEntity = classRepository.findById(classId)
            .orElseThrow(() -> new RuntimeException("Classe non trouvée: " + classId));
        
        if (classEntity.getLevelTeamId() == null) {
            throw new RuntimeException("Cette classe n'a pas d'équipe assignée");
        }
        
        LevelTeam team = levelTeamRepository.findById(classEntity.getLevelTeamId())
            .orElseThrow(() -> new RuntimeException("Équipe non trouvée"));
        
        Map<String, Object> result = new HashMap<>();
        result.put("classId", classId);
        result.put("className", classEntity.getClassName());
        result.put("level", classEntity.getLevel());
        
        List<TeamMemberDTO> teachers = new ArrayList<>();
        
        if (team.getMathTeacherId() != null) {
            teachers.add(buildTeacherDTO(team.getMathTeacherId(), "Mathématiques"));
        }
        if (team.getFrenchTeacherId() != null) {
            teachers.add(buildTeacherDTO(team.getFrenchTeacherId(), "Français"));
        }
        if (team.getArabicTeacherId() != null) {
            teachers.add(buildTeacherDTO(team.getArabicTeacherId(), "Arabe"));
        }
        
        result.put("teachers", teachers);
        result.put("numberOfTeachers", teachers.size());
        
        return result;
    }
    
    /**
     * Obtenir les classes d'un enseignant
     */
    @Transactional(readOnly = true)
    public List<ClassSummaryDTO> getTeacherClasses(Long teacherId) {
        log.info("Récupération des classes de l'enseignant ID: {}", teacherId);
        
        Teacher teacher = teacherRepository.findById(teacherId)
            .orElseThrow(() -> new RuntimeException("Enseignant non trouvé: " + teacherId));
        
        String fullName = teacher.getFirstName() + " " + teacher.getLastName();
        
        String sql = "SELECT * FROM view_classes_summary " +
                     "WHERE prof_maths = ? OR prof_francais = ? OR prof_arabe = ? " +
                     "ORDER BY level, class_name";
        
        return jdbcTemplate.query(sql, (rs, rowNum) -> {
            return ClassSummaryDTO.builder()
                .className(rs.getString("class_name"))
                .level(rs.getString("level"))
                .nbEleves(rs.getInt("nb_eleves"))
                .maxStudents(rs.getInt("max_students"))
                .profMaths(rs.getString("prof_maths"))
                .profFrancais(rs.getString("prof_francais"))
                .profArabe(rs.getString("prof_arabe"))
                .build();
        }, fullName, fullName, fullName);
    }
    
    /**
     * Mettre à jour l'équipe d'une classe
     */
    @Transactional
    public ClassWithTeamDTO updateClassTeam(Long classId, Long levelTeamId) {
        log.info("Mise à jour de l'équipe de la classe ID: {} avec l'équipe ID: {}", classId, levelTeamId);
        
        Class classEntity = classRepository.findById(classId)
            .orElseThrow(() -> new RuntimeException("Classe non trouvée: " + classId));
        
        if (levelTeamId != null) {
            // Vérifier que l'équipe existe
            if (!levelTeamRepository.existsById(levelTeamId)) {
                throw new RuntimeException("Équipe non trouvée: " + levelTeamId);
            }
            classEntity.setLevelTeamId(levelTeamId);
        } else {
            classEntity.setLevelTeamId(null);
        }
        
        classRepository.save(classEntity);
        log.info("Équipe mise à jour avec succès pour la classe: {}", classEntity.getClassName());
        
        return buildClassWithTeam(classEntity);
    }
    
    /**
     * Obtenir les statistiques globales des classes
     */
    @Transactional(readOnly = true)
    public Map<String, Object> getClassesStats() {
        log.info("Récupération des statistiques globales des classes");
        
        String sql = "SELECT " +
                     "COUNT(*) as total_classes, " +
                     "COUNT(DISTINCT level) as total_levels, " +
                     "COUNT(DISTINCT level_team_id) as total_teams, " +
                     "SUM(current_students) as total_students, " +
                     "AVG(current_students) as avg_students_per_class " +
                     "FROM classes";
        
        Map<String, Object> stats = jdbcTemplate.queryForMap(sql);
        
        // Ajouter les statistiques par niveau
        String levelSql = "SELECT level, COUNT(*) as nb_classes FROM classes GROUP BY level ORDER BY level";
        List<Map<String, Object>> levelStats = jdbcTemplate.queryForList(levelSql);
        stats.put("byLevel", levelStats);
        
        return stats;
    }
    
    /**
     * Obtenir les statistiques par niveau
     */
    @Transactional(readOnly = true)
    public List<Map<String, Object>> getStatsByLevel() {
        log.info("Récupération des statistiques par niveau");
        
        String sql = "SELECT " +
                     "lt.level, " +
                     "COUNT(c.id) as nb_classes, " +
                     "STRING_AGG(c.class_name, ', ' ORDER BY c.class_name) as classes, " +
                     "t_math.first_name || ' ' || t_math.last_name as prof_maths, " +
                     "t_french.first_name || ' ' || t_french.last_name as prof_francais, " +
                     "t_arabic.first_name || ' ' || t_arabic.last_name as prof_arabe " +
                     "FROM level_teams lt " +
                     "LEFT JOIN classes c ON lt.id = c.level_team_id " +
                     "LEFT JOIN teachers t_math ON lt.math_teacher_id = t_math.id " +
                     "LEFT JOIN teachers t_french ON lt.french_teacher_id = t_french.id " +
                     "LEFT JOIN teachers t_arabic ON lt.arabic_teacher_id = t_arabic.id " +
                     "WHERE lt.academic_year = '2024-2025' " +
                     "GROUP BY lt.level, t_math.first_name, t_math.last_name, " +
                     "t_french.first_name, t_french.last_name, t_arabic.first_name, t_arabic.last_name " +
                     "ORDER BY lt.level";
        
        return jdbcTemplate.queryForList(sql);
    }
    
    /**
     * Construire le DTO ClassWithTeam à partir d'une entité Class
     */
    private ClassWithTeamDTO buildClassWithTeam(Class classEntity) {
        ClassWithTeamDTO dto = ClassWithTeamDTO.builder()
            .classId(classEntity.getId())
            .className(classEntity.getClassName())
            .level(classEntity.getLevel())
            .groupNumber(classEntity.getGroupNumber())
            .maxStudents(classEntity.getMaxStudents())
            .currentStudents(classEntity.getCurrentStudents())
            .academicYear(classEntity.getAcademicYear())
            .levelTeamId(classEntity.getLevelTeamId())
            .build();
        
        // Ajouter les enseignants si une équipe est assignée
        if (classEntity.getLevelTeamId() != null) {
            levelTeamRepository.findById(classEntity.getLevelTeamId()).ifPresent(team -> {
                List<TeamMemberDTO> teachers = new ArrayList<>();
                
                if (team.getMathTeacherId() != null) {
                    teachers.add(buildTeacherDTO(team.getMathTeacherId(), "Mathématiques"));
                }
                if (team.getFrenchTeacherId() != null) {
                    teachers.add(buildTeacherDTO(team.getFrenchTeacherId(), "Français"));
                }
                if (team.getArabicTeacherId() != null) {
                    teachers.add(buildTeacherDTO(team.getArabicTeacherId(), "Arabe"));
                }
                
                dto.setTeachers(teachers);
            });
        }
        
        return dto;
    }
    
    /**
     * Construire un DTO enseignant
     */
    private TeamMemberDTO buildTeacherDTO(Long teacherId, String subject) {
        Teacher teacher = teacherRepository.findById(teacherId).orElse(null);
        if (teacher == null) {
            return null;
        }
        
        User user = userRepository.findById(teacher.getUserId()).orElse(null);
        
        return TeamMemberDTO.builder()
            .id(teacher.getId())
            .userId(teacher.getUserId())
            .firstName(teacher.getFirstName())
            .lastName(teacher.getLastName())
            .fullName(teacher.getFirstName() + " " + teacher.getLastName())
            .email(user != null ? user.getEmail() : null)
            .subject(subject)
            .phone(teacher.getPhone())
            .experienceYears(teacher.getExperienceYears())
            .build();
    }
}

