package com.tarl.authservice.controller;

import com.tarl.authservice.dto.TeamMemberDTO;
import com.tarl.authservice.dto.TeamResponseDTO;
import com.tarl.authservice.service.TeamService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Contrôleur REST pour la gestion des équipes pédagogiques
 */
@RestController
@RequestMapping("/api/teams")
@RequiredArgsConstructor
@Slf4j
public class TeamController {
    
    private final TeamService teamService;
    
    /**
     * GET /api/teams
     * Obtenir toutes les équipes pédagogiques
     */
    @GetMapping
    public ResponseEntity<List<TeamResponseDTO>> getAllTeams() {
        log.info("GET /api/teams - Récupération de toutes les équipes");
        try {
            List<TeamResponseDTO> teams = teamService.getAllTeams();
            return ResponseEntity.ok(teams);
        } catch (Exception e) {
            log.error("Erreur lors de la récupération des équipes", e);
            return ResponseEntity.internalServerError().build();
        }
    }
    
    /**
     * GET /api/teams/level/{level}
     * Obtenir une équipe par niveau
     */
    @GetMapping("/level/{level}")
    public ResponseEntity<TeamResponseDTO> getTeamByLevel(@PathVariable String level) {
        log.info("GET /api/teams/level/{} - Récupération de l'équipe", level);
        try {
            TeamResponseDTO team = teamService.getTeamByLevel(level);
            return ResponseEntity.ok(team);
        } catch (RuntimeException e) {
            log.error("Équipe non trouvée pour le niveau: {}", level, e);
            return ResponseEntity.notFound().build();
        } catch (Exception e) {
            log.error("Erreur lors de la récupération de l'équipe", e);
            return ResponseEntity.internalServerError().build();
        }
    }
    
    /**
     * GET /api/teams/teacher/{teacherId}
     * Obtenir l'équipe d'un enseignant
     */
    @GetMapping("/teacher/{teacherId}")
    public ResponseEntity<TeamResponseDTO> getTeacherTeam(@PathVariable Long teacherId) {
        log.info("GET /api/teams/teacher/{} - Récupération de l'équipe de l'enseignant", teacherId);
        try {
            TeamResponseDTO team = teamService.getTeacherTeam(teacherId);
            return ResponseEntity.ok(team);
        } catch (RuntimeException e) {
            log.error("Équipe non trouvée pour l'enseignant: {}", teacherId, e);
            return ResponseEntity.notFound().build();
        } catch (Exception e) {
            log.error("Erreur lors de la récupération de l'équipe de l'enseignant", e);
            return ResponseEntity.internalServerError().build();
        }
    }
    
    /**
     * GET /api/teams/student/{studentId}/teachers
     * Obtenir les enseignants d'un élève
     */
    @GetMapping("/student/{studentId}/teachers")
    public ResponseEntity<List<TeamMemberDTO>> getStudentTeachers(@PathVariable Long studentId) {
        log.info("GET /api/teams/student/{}/teachers - Récupération des enseignants de l'élève", studentId);
        try {
            List<TeamMemberDTO> teachers = teamService.getStudentTeachers(studentId);
            return ResponseEntity.ok(teachers);
        } catch (RuntimeException e) {
            log.error("Enseignants non trouvés pour l'élève: {}", studentId, e);
            return ResponseEntity.notFound().build();
        } catch (Exception e) {
            log.error("Erreur lors de la récupération des enseignants de l'élève", e);
            return ResponseEntity.internalServerError().build();
        }
    }
    
    /**
     * PUT /api/teams/level/{level}
     * Mettre à jour une équipe pédagogique (ADMIN uniquement)
     * 
     * Body: {
     *   "mathTeacherId": 1,
     *   "frenchTeacherId": 2,
     *   "arabicTeacherId": 3
     * }
     */
    @PreAuthorize("hasRole('ADMIN')")
    @PutMapping("/level/{level}")
    public ResponseEntity<?> updateTeam(
            @PathVariable String level,
            @RequestBody Map<String, Long> teamData) {
        log.info("PUT /api/teams/level/{} - Mise à jour de l'équipe", level);
        try {
            Long mathTeacherId = teamData.get("mathTeacherId");
            Long frenchTeacherId = teamData.get("frenchTeacherId");
            Long arabicTeacherId = teamData.get("arabicTeacherId");
            
            TeamResponseDTO updated = teamService.updateTeam(level, mathTeacherId, frenchTeacherId, arabicTeacherId);
            log.info("Équipe {} mise à jour avec succès", level);
            return ResponseEntity.ok(updated);
            
        } catch (RuntimeException e) {
            log.error("Erreur de validation lors de la mise à jour de l'équipe {}: {}", level, e.getMessage());
            
            // Retourner un message d'erreur détaillé
            Map<String, Object> errorResponse = new HashMap<>();
            errorResponse.put("error", "Validation failed");
            errorResponse.put("message", e.getMessage());
            errorResponse.put("level", level);
            errorResponse.put("timestamp", System.currentTimeMillis());
            
            return ResponseEntity
                .status(HttpStatus.BAD_REQUEST)
                .body(errorResponse);
                
        } catch (Exception e) {
            log.error("Erreur serveur lors de la mise à jour de l'équipe {}", level, e);
            
            Map<String, Object> errorResponse = new HashMap<>();
            errorResponse.put("error", "Internal server error");
            errorResponse.put("message", "Une erreur inattendue s'est produite");
            errorResponse.put("timestamp", System.currentTimeMillis());
            
            return ResponseEntity
                .status(HttpStatus.INTERNAL_SERVER_ERROR)
                .body(errorResponse);
        }
    }
}

