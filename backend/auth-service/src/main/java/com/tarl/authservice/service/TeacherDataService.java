package com.tarl.authservice.service;

import com.tarl.authservice.dto.*;
import com.tarl.authservice.entity.*;
import com.tarl.authservice.repository.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.stream.Collectors;

/**
 * Service pour gérer les données du dashboard enseignant
 */
@Service
@Transactional(readOnly = true)
public class TeacherDataService {

    @Autowired
    private TeacherRepository teacherRepository;

    @Autowired
    private StudentRepository studentRepository;

    @Autowired
    private TarlGroupRepository tarlGroupRepository;

    @Autowired
    private TarlGroupStudentRepository tarlGroupStudentRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private LevelTeamRepository levelTeamRepository;

    /**
     * Obtenir toutes les classes d'un enseignant
     * Basé sur son niveau (gradeLevel) et sa matière
     */
    public List<TeacherDashboardDto.ClassSummaryDto> getTeacherClasses(Long teacherId) {
        Teacher teacher = teacherRepository.findById(teacherId)
                .orElseThrow(() -> new RuntimeException("Enseignant introuvable"));

        // Récupérer les élèves du même niveau que l'enseignant
        String gradeLevel = teacher.getGradeLevel();
        if (gradeLevel == null) {
            return new ArrayList<>();
        }

        // Convertir le gradeLevel en ClassLevel enum
        Student.ClassLevel classLevel = Student.ClassLevel.valueOf(gradeLevel);
        
        // Récupérer tous les élèves de ce niveau
        List<Student> students = studentRepository.findByClassLevel(classLevel);

        // Regrouper par assignedClass
        Map<String, List<Student>> studentsByClass = students.stream()
                .filter(s -> s.getAssignedClass() != null)
                .collect(Collectors.groupingBy(Student::getAssignedClass));

        // Créer les DTOs pour chaque classe
        List<TeacherDashboardDto.ClassSummaryDto> classes = new ArrayList<>();
        
        for (Map.Entry<String, List<Student>> entry : studentsByClass.entrySet()) {
            String className = entry.getKey();
            List<Student> classStudents = entry.getValue();
            
            TeacherDashboardDto.ClassSummaryDto classDto = new TeacherDashboardDto.ClassSummaryDto();
            classDto.setClassName(className);
            classDto.setLevel(gradeLevel);
            classDto.setStudentCount(classStudents.size());
            
            // Calculer la progression moyenne (basée sur les groupes TARL)
            Double avgProgress = calculateAverageProgressForClass(classStudents, teacher.getSubject());
            classDto.setAverageProgress(avgProgress);
            
            // Ajouter la matière de l'enseignant
            classDto.setSubjects(Arrays.asList(teacher.getSubject()));
            
            classes.add(classDto);
        }

        return classes;
    }

    /**
     * Obtenir tous les élèves d'un enseignant
     */
    public List<StudentSummaryDto> getTeacherStudents(Long teacherId) {
        Teacher teacher = teacherRepository.findById(teacherId)
                .orElseThrow(() -> new RuntimeException("Enseignant introuvable"));

        String gradeLevel = teacher.getGradeLevel();
        if (gradeLevel == null) {
            return new ArrayList<>();
        }

        Student.ClassLevel classLevel = Student.ClassLevel.valueOf(gradeLevel);
        List<Student> students = studentRepository.findByClassLevel(classLevel);

        return students.stream()
                .map(student -> mapStudentToDto(student, teacher.getSubject()))
                .collect(Collectors.toList());
    }

    /**
     * Obtenir tous les groupes pédagogiques d'un enseignant
     * (Basé sur les groupes TARL)
     */
    public List<GroupSummaryDto> getTeacherGroups(Long teacherId) {
        Teacher teacher = teacherRepository.findById(teacherId)
                .orElseThrow(() -> new RuntimeException("Enseignant introuvable"));

        // Récupérer les groupes TARL de cet enseignant
        List<TarlGroup> tarlGroups = tarlGroupRepository.findByTeacherId(teacherId);

        return tarlGroups.stream()
                .map(this::mapTarlGroupToDto)
                .collect(Collectors.toList());
    }

    /**
     * Obtenir les activités récentes d'un enseignant
     */
    public List<TeacherDashboardDto.RecentActivityDto> getRecentActivities(Long teacherId) {
        List<TeacherDashboardDto.RecentActivityDto> activities = new ArrayList<>();

        // Récupérer les groupes TARL récemment créés
        List<TarlGroup> recentGroups = tarlGroupRepository.findByTeacherId(teacherId);
        
        for (TarlGroup group : recentGroups) {
            if (group.getCreatedAt() != null && 
                group.getCreatedAt().isAfter(LocalDateTime.now().minusDays(7))) {
                
                TeacherDashboardDto.RecentActivityDto activity = new TeacherDashboardDto.RecentActivityDto();
                activity.setType("GROUP_CREATED");
                activity.setDescription("Groupe TARL créé : " + group.getGroupName());
                activity.setTimestamp(formatDateTime(group.getCreatedAt()));
                activities.add(activity);
            }
        }

        // Récupérer les élèves récemment ajoutés aux groupes
        List<TarlGroupStudent> recentAssignments = tarlGroupStudentRepository
                .findByTarlGroup_TeacherIdOrderByJoinedAtDesc(teacherId);

        for (TarlGroupStudent assignment : recentAssignments.stream().limit(10).toList()) {
            if (assignment.getJoinedAt() != null &&
                assignment.getJoinedAt().isAfter(LocalDateTime.now().minusDays(7))) {
                
                TeacherDashboardDto.RecentActivityDto activity = new TeacherDashboardDto.RecentActivityDto();
                activity.setType("STUDENT_ASSIGNED");
                activity.setDescription("Élève ajouté au groupe : " + assignment.getTarlGroup().getGroupName());
                activity.setStudentName(assignment.getStudentFirstName() + " " + assignment.getStudentLastName());
                activity.setTimestamp(formatDateTime(assignment.getJoinedAt()));
                activities.add(activity);
            }
        }

        // Trier par date décroissante
        activities.sort((a, b) -> b.getTimestamp().compareTo(a.getTimestamp()));

        return activities.stream().limit(20).collect(Collectors.toList());
    }

    /**
     * Calculer la progression moyenne pour une classe dans une matière
     */
    private Double calculateAverageProgressForClass(List<Student> students, String subject) {
        List<Double> progresses = new ArrayList<>();

        for (Student student : students) {
            // Récupérer les groupes TARL de cet élève dans cette matière
            List<TarlGroupStudent> groupStudents = tarlGroupStudentRepository
                    .findByStudentId(student.getId());

            for (TarlGroupStudent gs : groupStudents) {
                if (gs.getTarlGroup() != null && 
                    subject.equals(gs.getTarlGroup().getSubject()) &&
                    gs.getCurrentProgress() != null) {
                    progresses.add(gs.getCurrentProgress().doubleValue());
                }
            }
        }

        if (progresses.isEmpty()) {
            return 0.0;
        }

        return progresses.stream()
                .mapToDouble(Double::doubleValue)
                .average()
                .orElse(0.0);
    }

    /**
     * Mapper un Student vers StudentSummaryDto
     */
    private StudentSummaryDto mapStudentToDto(Student student, String subject) {
        StudentSummaryDto dto = new StudentSummaryDto();
        dto.setId(student.getId());
        dto.setName(student.getFirstName() + " " + student.getLastName());
        
        // Récupérer l'email depuis User
        User user = userRepository.findById(student.getUserId()).orElse(null);
        if (user != null) {
            dto.setEmail(user.getEmail());
        }
        
        dto.setClassName(student.getAssignedClass() != null ? student.getAssignedClass() : "Non assigné");
        dto.setClassLevel(student.getClassLevel() != null ? student.getClassLevel().name() : "");

        // Récupérer le niveau TARL et la progression
        TarlGroupStudent groupStudent = tarlGroupStudentRepository
                .findByStudentId(student.getId())
                .stream()
                .filter(gs -> gs.getTarlGroup() != null && 
                             subject.equals(gs.getTarlGroup().getSubject()))
                .findFirst()
                .orElse(null);

        if (groupStudent != null) {
            dto.setCurrentLevel(groupStudent.getTarlGroup().getTarlLevel());
            dto.setProgress(groupStudent.getCurrentProgress() != null ? 
                           groupStudent.getCurrentProgress().doubleValue() : 0.0);
        } else {
            dto.setCurrentLevel("Non évalué");
            dto.setProgress(0.0);
        }

        dto.setNeedsAttention(dto.getProgress() < 50.0);
        dto.setLastActivity("Récemment actif");

        return dto;
    }

    /**
     * Mapper un TarlGroup vers GroupSummaryDto
     */
    private GroupSummaryDto mapTarlGroupToDto(TarlGroup group) {
        GroupSummaryDto dto = new GroupSummaryDto();
        dto.setId(group.getId());
        dto.setName(group.getGroupName());
        dto.setLevel(group.getTarlLevel());
        dto.setSubject(group.getSubject());
        dto.setDescription(group.getDescription());

        // Compter les élèves
        List<TarlGroupStudent> students = tarlGroupStudentRepository.findByTarlGroupId(group.getId());
        dto.setStudentCount(students.size());

        // Calculer la progression moyenne
        Double avgProgress = students.stream()
                .filter(s -> s.getCurrentProgress() != null)
                .mapToDouble(s -> s.getCurrentProgress().doubleValue())
                .average()
                .orElse(0.0);
        dto.setAverageProgress(avgProgress);

        return dto;
    }

    /**
     * Formater LocalDateTime en String
     */
    private String formatDateTime(LocalDateTime dateTime) {
        if (dateTime == null) return "";
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm:ss");
        return dateTime.format(formatter);
    }
}

