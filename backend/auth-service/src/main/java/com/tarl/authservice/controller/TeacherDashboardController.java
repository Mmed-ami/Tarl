package com.tarl.authservice.controller;

import com.tarl.authservice.dto.*;
import com.tarl.authservice.service.TeacherDashboardService;
import com.tarl.authservice.service.TeacherDataService;
import com.tarl.authservice.service.TarlGroupService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.math.BigDecimal;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/teachers")
public class TeacherDashboardController {

    @Autowired
    private TeacherDashboardService teacherDashboardService;

    @Autowired
    private TeacherDataService teacherDataService;

    @Autowired
    private TarlGroupService tarlGroupService;

    /**
     * Obtenir le dashboard complet d'un enseignant
     */
    @GetMapping("/{teacherId}/dashboard")
    @PreAuthorize("hasAnyRole('TEACHER', 'ADMIN')")
    public ResponseEntity<TeacherDashboardDto> getTeacherDashboard(@PathVariable Long teacherId) {
        try {
            TeacherDashboardDto dashboard = teacherDashboardService.getTeacherDashboard(teacherId);
            return ResponseEntity.ok(dashboard);
        } catch (Exception e) {
            return ResponseEntity.badRequest().build();
        }
    }

    /**
     * Obtenir le dashboard par userId
     */
    @GetMapping("/dashboard/me")
    @PreAuthorize("hasRole('TEACHER')")
    public ResponseEntity<TeacherDashboardDto> getMyDashboard(@RequestParam Long userId) {
        try {
            TeacherDashboardDto dashboard = teacherDashboardService.getTeacherDashboardByUserId(userId);
            return ResponseEntity.ok(dashboard);
        } catch (Exception e) {
            return ResponseEntity.badRequest().build();
        }
    }

    /**
     * Obtenir tous les groupes TARL (pour admins)
     */
    @GetMapping("/tarl-groups/all")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<List<TarlGroupDto>> getAllTarlGroups() {
        List<TarlGroupDto> groups = tarlGroupService.getAllGroups();
        return ResponseEntity.ok(groups);
    }
    
    /**
     * Obtenir tous les groupes TARL d'un enseignant
     */
    @GetMapping("/{teacherId}/tarl-groups")
    @PreAuthorize("hasAnyRole('TEACHER', 'ADMIN')")
    public ResponseEntity<List<TarlGroupDto>> getTeacherTarlGroups(@PathVariable Long teacherId) {
        List<TarlGroupDto> groups = tarlGroupService.getTeacherGroups(teacherId);
        return ResponseEntity.ok(groups);
    }

    /**
     * Obtenir les détails d'un groupe TARL avec ses élèves
     */
    @GetMapping("/tarl-groups/{groupId}")
    @PreAuthorize("hasAnyRole('TEACHER', 'ADMIN')")
    public ResponseEntity<TarlGroupDto> getTarlGroupDetails(@PathVariable Long groupId) {
        return tarlGroupService.getGroupWithStudents(groupId)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    /**
     * Créer un nouveau groupe TARL
     */
    @PostMapping("/{teacherId}/tarl-groups")
    @PreAuthorize("hasAnyRole('TEACHER', 'ADMIN')")
    public ResponseEntity<TarlGroupDto> createTarlGroup(
            @PathVariable Long teacherId,
            @RequestBody TarlGroupDto groupDto) {
        try {
            groupDto.setTeacherId(teacherId);
            TarlGroupDto created = tarlGroupService.createGroup(groupDto);
            return ResponseEntity.ok(created);
        } catch (Exception e) {
            return ResponseEntity.badRequest().build();
        }
    }

    /**
     * Créer automatiquement des groupes TARL pour une matière
     */
    @PostMapping("/{teacherId}/tarl-groups/auto-create")
    @PreAuthorize("hasAnyRole('TEACHER', 'ADMIN')")
    public ResponseEntity<List<TarlGroupDto>> autoCreateTarlGroups(
            @PathVariable Long teacherId,
            @RequestBody Map<String, String> request) {
        try {
            String subject = request.get("subject");
            String classLevel = request.get("classLevel");
            
            List<TarlGroupDto> groups = tarlGroupService.createAutoGroupsForSubject(
                    subject, teacherId, classLevel);
            return ResponseEntity.ok(groups);
        } catch (Exception e) {
            return ResponseEntity.badRequest().build();
        }
    }

    /**
     * Assigner un élève à un groupe TARL
     */
    @PostMapping("/tarl-groups/{groupId}/students")
    @PreAuthorize("hasAnyRole('TEACHER', 'ADMIN')")
    public ResponseEntity<TarlGroupStudentDto> assignStudentToGroup(
            @PathVariable Long groupId,
            @RequestBody Map<String, Object> request) {
        try {
            Long studentId = Long.valueOf(request.get("studentId").toString());
            BigDecimal entryScore = request.containsKey("entryScore") 
                    ? new BigDecimal(request.get("entryScore").toString()) 
                    : BigDecimal.ZERO;
            String reason = request.getOrDefault("reason", "MANUAL").toString();
            
            TarlGroupStudentDto result = tarlGroupService.assignStudentToGroup(
                    groupId, studentId, entryScore, reason);
            return ResponseEntity.ok(result);
        } catch (Exception e) {
            return ResponseEntity.badRequest().build();
        }
    }

    /**
     * Retirer un élève d'un groupe TARL
     */
    @DeleteMapping("/tarl-groups/{groupId}/students/{studentId}")
    @PreAuthorize("hasAnyRole('TEACHER', 'ADMIN')")
    public ResponseEntity<Void> removeStudentFromGroup(
            @PathVariable Long groupId,
            @PathVariable Long studentId) {
        try {
            tarlGroupService.removeStudentFromGroup(groupId, studentId);
            return ResponseEntity.ok().build();
        } catch (Exception e) {
            return ResponseEntity.badRequest().build();
        }
    }

    /**
     * Mettre à jour la progression d'un élève dans un groupe
     */
    @PutMapping("/tarl-groups/{groupId}/students/{studentId}/progress")
    @PreAuthorize("hasAnyRole('TEACHER', 'ADMIN')")
    public ResponseEntity<Void> updateStudentProgress(
            @PathVariable Long groupId,
            @PathVariable Long studentId,
            @RequestBody Map<String, Object> request) {
        try {
            BigDecimal progress = new BigDecimal(request.get("progress").toString());
            tarlGroupService.updateStudentProgress(groupId, studentId, progress);
            return ResponseEntity.ok().build();
        } catch (Exception e) {
            return ResponseEntity.badRequest().build();
        }
    }

    // ============================================================
    // NOUVEAUX ENDPOINTS POUR DASHBOARD COMPLET
    // ============================================================

    /**
     * GET /api/teachers/classes
     * Obtenir toutes les classes d'un enseignant
     */
    @GetMapping("/classes")
    @PreAuthorize("hasRole('TEACHER')")
    public ResponseEntity<List<TeacherDashboardDto.ClassSummaryDto>> getTeacherClasses(
            @RequestParam Long teacherId) {
        try {
            List<TeacherDashboardDto.ClassSummaryDto> classes = 
                teacherDataService.getTeacherClasses(teacherId);
            return ResponseEntity.ok(classes);
        } catch (Exception e) {
            return ResponseEntity.badRequest().build();
        }
    }

    /**
     * GET /api/teachers/students
     * Obtenir tous les élèves d'un enseignant
     */
    @GetMapping("/students")
    @PreAuthorize("hasRole('TEACHER')")
    public ResponseEntity<List<StudentSummaryDto>> getTeacherStudents(
            @RequestParam Long teacherId) {
        try {
            List<StudentSummaryDto> students = 
                teacherDataService.getTeacherStudents(teacherId);
            return ResponseEntity.ok(students);
        } catch (Exception e) {
            return ResponseEntity.badRequest().build();
        }
    }

    /**
     * GET /api/teachers/groups
     * Obtenir tous les groupes pédagogiques d'un enseignant
     */
    @GetMapping("/groups")
    @PreAuthorize("hasRole('TEACHER')")
    public ResponseEntity<List<GroupSummaryDto>> getTeacherGroups(
            @RequestParam Long teacherId) {
        try {
            List<GroupSummaryDto> groups = 
                teacherDataService.getTeacherGroups(teacherId);
            return ResponseEntity.ok(groups);
        } catch (Exception e) {
            return ResponseEntity.badRequest().build();
        }
    }

    /**
     * GET /api/teachers/recent-activities
     * Obtenir les activités récentes d'un enseignant
     */
    @GetMapping("/recent-activities")
    @PreAuthorize("hasRole('TEACHER')")
    public ResponseEntity<List<TeacherDashboardDto.RecentActivityDto>> getRecentActivities(
            @RequestParam Long teacherId) {
        try {
            List<TeacherDashboardDto.RecentActivityDto> activities = 
                teacherDataService.getRecentActivities(teacherId);
            return ResponseEntity.ok(activities);
        } catch (Exception e) {
            return ResponseEntity.badRequest().build();
        }
    }
}

