package com.tarl.authservice.controller;

import com.tarl.authservice.dto.ClassWithTeamDTO;
import com.tarl.authservice.dto.ClassSummaryDTO;
import com.tarl.authservice.service.ClassTeamService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

/**
 * Contrôleur REST pour la gestion des classes avec leurs équipes pédagogiques
 */
@RestController
@RequestMapping("/api/classes")
@RequiredArgsConstructor
@Slf4j
public class ClassTeamController {
    
    private final ClassTeamService classTeamService;
    
    /**
     * GET /api/classes
     * Obtenir toutes les classes avec leurs enseignants
     */
    @GetMapping
    public ResponseEntity<List<ClassSummaryDTO>> getAllClasses() {
        log.info("GET /api/classes - Récupération de toutes les classes");
        try {
            List<ClassSummaryDTO> classes = classTeamService.getAllClasses();
            return ResponseEntity.ok(classes);
        } catch (Exception e) {
            log.error("Erreur lors de la récupération des classes", e);
            return ResponseEntity.internalServerError().build();
        }
    }
    
    /**
     * GET /api/classes/{classId}
     * Obtenir une classe spécifique avec son équipe
     */
    @GetMapping("/{classId}")
    public ResponseEntity<ClassWithTeamDTO> getClassById(@PathVariable Long classId) {
        log.info("GET /api/classes/{} - Récupération de la classe", classId);
        try {
            ClassWithTeamDTO classData = classTeamService.getClassById(classId);
            return ResponseEntity.ok(classData);
        } catch (RuntimeException e) {
            log.error("Classe non trouvée: {}", classId, e);
            return ResponseEntity.notFound().build();
        } catch (Exception e) {
            log.error("Erreur lors de la récupération de la classe", e);
            return ResponseEntity.internalServerError().build();
        }
    }
    
    /**
     * GET /api/classes/name/{className}
     * Obtenir une classe par son nom
     */
    @GetMapping("/name/{className}")
    public ResponseEntity<ClassWithTeamDTO> getClassByName(@PathVariable String className) {
        log.info("GET /api/classes/name/{} - Récupération de la classe", className);
        try {
            ClassWithTeamDTO classData = classTeamService.getClassByName(className);
            return ResponseEntity.ok(classData);
        } catch (RuntimeException e) {
            log.error("Classe non trouvée: {}", className, e);
            return ResponseEntity.notFound().build();
        } catch (Exception e) {
            log.error("Erreur lors de la récupération de la classe", e);
            return ResponseEntity.internalServerError().build();
        }
    }
    
    /**
     * GET /api/classes/level/{level}
     * Obtenir toutes les classes d'un niveau
     */
    @GetMapping("/level/{level}")
    public ResponseEntity<List<ClassSummaryDTO>> getClassesByLevel(@PathVariable String level) {
        log.info("GET /api/classes/level/{} - Récupération des classes", level);
        try {
            List<ClassSummaryDTO> classes = classTeamService.getClassesByLevel(level);
            return ResponseEntity.ok(classes);
        } catch (Exception e) {
            log.error("Erreur lors de la récupération des classes du niveau: {}", level, e);
            return ResponseEntity.internalServerError().build();
        }
    }
    
    /**
     * GET /api/classes/{classId}/teachers
     * Obtenir les enseignants d'une classe
     */
    @GetMapping("/{classId}/teachers")
    public ResponseEntity<Map<String, Object>> getClassTeachers(@PathVariable Long classId) {
        log.info("GET /api/classes/{}/teachers - Récupération des enseignants", classId);
        try {
            Map<String, Object> teachers = classTeamService.getClassTeachers(classId);
            return ResponseEntity.ok(teachers);
        } catch (RuntimeException e) {
            log.error("Enseignants non trouvés pour la classe: {}", classId, e);
            return ResponseEntity.notFound().build();
        } catch (Exception e) {
            log.error("Erreur lors de la récupération des enseignants", e);
            return ResponseEntity.internalServerError().build();
        }
    }
    
    /**
     * GET /api/classes/teacher/{teacherId}
     * Obtenir les classes d'un enseignant
     */
    @GetMapping("/teacher/{teacherId}")
    public ResponseEntity<List<ClassSummaryDTO>> getTeacherClasses(@PathVariable Long teacherId) {
        log.info("GET /api/classes/teacher/{} - Récupération des classes de l'enseignant", teacherId);
        try {
            List<ClassSummaryDTO> classes = classTeamService.getTeacherClasses(teacherId);
            return ResponseEntity.ok(classes);
        } catch (RuntimeException e) {
            log.error("Classes non trouvées pour l'enseignant: {}", teacherId, e);
            return ResponseEntity.notFound().build();
        } catch (Exception e) {
            log.error("Erreur lors de la récupération des classes de l'enseignant", e);
            return ResponseEntity.internalServerError().build();
        }
    }
    
    /**
     * PUT /api/classes/{classId}/team
     * Modifier l'équipe d'une classe
     * 
     * Body: {
     *   "levelTeamId": 1
     * }
     */
    @PutMapping("/{classId}/team")
    public ResponseEntity<ClassWithTeamDTO> updateClassTeam(
            @PathVariable Long classId,
            @RequestBody Map<String, Long> teamData) {
        log.info("PUT /api/classes/{}/team - Mise à jour de l'équipe", classId);
        try {
            Long levelTeamId = teamData.get("levelTeamId");
            ClassWithTeamDTO updated = classTeamService.updateClassTeam(classId, levelTeamId);
            return ResponseEntity.ok(updated);
        } catch (RuntimeException e) {
            log.error("Erreur lors de la mise à jour de l'équipe de la classe: {}", classId, e);
            return ResponseEntity.notFound().build();
        } catch (Exception e) {
            log.error("Erreur lors de la mise à jour de l'équipe", e);
            return ResponseEntity.internalServerError().build();
        }
    }
    
    /**
     * GET /api/classes/stats
     * Obtenir les statistiques globales des classes
     */
    @GetMapping("/stats")
    public ResponseEntity<Map<String, Object>> getClassesStats() {
        log.info("GET /api/classes/stats - Récupération des statistiques");
        try {
            Map<String, Object> stats = classTeamService.getClassesStats();
            return ResponseEntity.ok(stats);
        } catch (Exception e) {
            log.error("Erreur lors de la récupération des statistiques", e);
            return ResponseEntity.internalServerError().build();
        }
    }
    
    /**
     * GET /api/classes/stats/level
     * Obtenir les statistiques par niveau
     */
    @GetMapping("/stats/level")
    public ResponseEntity<List<Map<String, Object>>> getStatsByLevel() {
        log.info("GET /api/classes/stats/level - Récupération des statistiques par niveau");
        try {
            List<Map<String, Object>> stats = classTeamService.getStatsByLevel();
            return ResponseEntity.ok(stats);
        } catch (Exception e) {
            log.error("Erreur lors de la récupération des statistiques par niveau", e);
            return ResponseEntity.internalServerError().build();
        }
    }
}

