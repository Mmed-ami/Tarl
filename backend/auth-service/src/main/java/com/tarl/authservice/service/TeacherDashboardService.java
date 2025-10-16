package com.tarl.authservice.service;

import com.tarl.authservice.dto.TeacherDashboardDto;
import com.tarl.authservice.dto.TarlGroupDto;
import com.tarl.authservice.entity.*;
import com.tarl.authservice.repository.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

@Service
@Transactional(readOnly = true)
public class TeacherDashboardService {

    @Autowired
    private TeacherRepository teacherRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private TarlGroupService tarlGroupService;

    @Autowired
    private TarlGroupRepository tarlGroupRepository;

    @Autowired
    private TarlGroupStudentRepository tarlGroupStudentRepository;

    /**
     * Obtenir toutes les données du dashboard pour un enseignant
     */
    public TeacherDashboardDto getTeacherDashboard(Long teacherId) {
        TeacherDashboardDto dashboard = new TeacherDashboardDto();

        // Informations de l'enseignant
        Teacher teacher = teacherRepository.findById(teacherId)
                .orElseThrow(() -> new RuntimeException("Enseignant introuvable"));
        
        dashboard.setTeacherInfo(createTeacherInfo(teacher));

        // Statistiques
        dashboard.setStats(calculateStats(teacherId));

        // Classes (à implémenter selon votre logique)
        dashboard.setClasses(getTeacherClasses(teacherId));

        // Groupes TARL
        List<TarlGroupDto> groups = tarlGroupService.getTeacherGroups(teacherId);
        dashboard.setTarlGroups(groups);

        // Activités récentes
        dashboard.setRecentActivities(getRecentActivities(teacherId));

        return dashboard;
    }

    /**
     * Créer les informations de l'enseignant
     */
    private TeacherDashboardDto.TeacherInfoDto createTeacherInfo(Teacher teacher) {
        TeacherDashboardDto.TeacherInfoDto info = new TeacherDashboardDto.TeacherInfoDto();
        info.setId(teacher.getId());
        info.setFirstName(teacher.getFirstName());
        info.setLastName(teacher.getLastName());
        info.setSubject(teacher.getSubject());
        info.setSchool(teacher.getSchool());

        userRepository.findById(teacher.getUserId()).ifPresent(user -> {
            info.setEmail(user.getEmail());
        });

        return info;
    }

    /**
     * Calculer les statistiques du dashboard
     */
    private TeacherDashboardDto.DashboardStatsDto calculateStats(Long teacherId) {
        TeacherDashboardDto.DashboardStatsDto stats = new TeacherDashboardDto.DashboardStatsDto();

        // Nombre total de groupes TARL
        long groupCount = tarlGroupRepository.countActiveGroupsByTeacher(teacherId);
        stats.setTotalTarlGroups((int) groupCount);

        // Nombre d'élèves dans les groupes TARL
        Long studentsInGroups = tarlGroupRepository.countStudentsInTeacherGroups(teacherId);
        stats.setStudentsInTarlGroups(studentsInGroups != null ? studentsInGroups.intValue() : 0);

        // Progression moyenne (calculée sur tous les groupes)
        List<TarlGroupDto> groups = tarlGroupService.getTeacherGroups(teacherId);
        if (!groups.isEmpty()) {
            double avgProgress = groups.stream()
                    .filter(g -> g.getAverageProgress() != null)
                    .mapToDouble(TarlGroupDto::getAverageProgress)
                    .average()
                    .orElse(0.0);
            stats.setAverageProgress(Math.round(avgProgress * 100.0) / 100.0);
        } else {
            stats.setAverageProgress(0.0);
        }

        // Élèves nécessitant une attention (progression < 50%)
        int studentsNeedingAttention = groups.stream()
                .filter(g -> g.getAverageProgress() != null && g.getAverageProgress() < 50.0)
                .mapToInt(TarlGroupDto::getCurrentStudents)
                .sum();
        stats.setStudentsNeedingAttention(studentsNeedingAttention);

        // Total d'élèves et de classes
        stats.setTotalStudents(stats.getStudentsInTarlGroups());
        stats.setTotalClasses((int) groupCount); // Nombre de groupes TARL = nombre de classes

        return stats;
    }

    /**
     * Obtenir les classes de l'enseignant
     * Les "classes" correspondent aux groupes TARL assignés à l'enseignant
     */
    private List<TeacherDashboardDto.ClassSummaryDto> getTeacherClasses(Long teacherId) {
        // Récupérer les groupes TARL de l'enseignant
        List<TarlGroupDto> groups = tarlGroupService.getTeacherGroups(teacherId);
        
        // Convertir les groupes TARL en ClassSummaryDto
        return groups.stream()
                .map(group -> {
                    TeacherDashboardDto.ClassSummaryDto classDto = new TeacherDashboardDto.ClassSummaryDto();
                    classDto.setId(group.getId());
                    classDto.setClassName(group.getGroupName());
                    classDto.setLevel(group.getClassLevel());
                    classDto.setStudentCount(group.getCurrentStudents());
                    classDto.setAverageProgress(group.getAverageProgress() != null ? group.getAverageProgress() : 0.0);
                    
                    // Ajouter la matière du groupe comme subject
                    List<String> subjects = new ArrayList<>();
                    subjects.add(group.getSubject());
                    classDto.setSubjects(subjects);
                    
                    return classDto;
                })
                .collect(Collectors.toList());
    }

    /**
     * Obtenir les activités récentes
     */
    private List<TeacherDashboardDto.RecentActivityDto> getRecentActivities(Long teacherId) {
        List<TeacherDashboardDto.RecentActivityDto> activities = new ArrayList<>();

        // TODO: Implémenter la logique pour récupérer les activités récentes
        // Pour l'instant, créer quelques activités d'exemple
        
        TeacherDashboardDto.RecentActivityDto activity1 = new TeacherDashboardDto.RecentActivityDto();
        activity1.setType("group_creation");
        activity1.setDescription("Groupes TARL créés automatiquement");
        activity1.setTimestamp(java.time.LocalDateTime.now().toString());
        activities.add(activity1);

        return activities;
    }

    /**
     * Obtenir le résumé d'un enseignant par son userId
     */
    public TeacherDashboardDto getTeacherDashboardByUserId(Long userId) {
        Teacher teacher = teacherRepository.findByUserId(userId)
                .orElseThrow(() -> new RuntimeException("Enseignant introuvable pour cet utilisateur"));
        
        return getTeacherDashboard(teacher.getId());
    }
}

