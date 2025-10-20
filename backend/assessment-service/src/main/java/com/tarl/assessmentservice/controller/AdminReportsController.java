package com.tarl.assessmentservice.controller;

import com.tarl.assessmentservice.dto.SubjectStatsDTO;
import com.tarl.assessmentservice.dto.StudentResultDTO;
import com.tarl.assessmentservice.dto.StudentDetailedReportDTO;
import com.tarl.assessmentservice.service.AdminReportsService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * Controller pour les rapports et statistiques de l'admin
 * Endpoints utilisés par AdminReportsPage.jsx dans le frontend
 */
@RestController
@RequestMapping("/api/test-results")
@RequiredArgsConstructor
@Slf4j
public class AdminReportsController {

    private final AdminReportsService adminReportsService;

    /**
     * Récupère les statistiques par matière pour un niveau donné
     * GET /api/test-results/stats-by-subject/{level}
     * 
     * @param level Niveau (CE1, CE2, ..., CE6)
     * @return Liste des statistiques par matière
     */
    @GetMapping("/stats-by-subject/{level}")
    public ResponseEntity<List<SubjectStatsDTO>> getStatsBySubject(@PathVariable String level) {
        log.info("📊 GET /api/test-results/stats-by-subject/{}", level);
        
        try {
            List<SubjectStatsDTO> stats = adminReportsService.getStatsBySubject(level);
            log.info("✅ Retour de {} matières pour le niveau {}", stats.size(), level);
            return ResponseEntity.ok(stats);
            
        } catch (Exception e) {
            log.error("❌ Erreur lors de la récupération des stats par matière: {}", e.getMessage(), e);
            return ResponseEntity.internalServerError().build();
        }
    }

    /**
     * Récupère la liste des élèves ayant passé un test dans une matière donnée
     * GET /api/test-results/by-subject/{subject}?level={level}
     * 
     * @param subject Matière (Mathématiques, Français, Arabe)
     * @param level Niveau (CE1, CE2, ..., CE6)
     * @return Liste des résultats élèves
     */
    @GetMapping("/by-subject/{subject}")
    public ResponseEntity<List<StudentResultDTO>> getResultsBySubject(
            @PathVariable String subject,
            @RequestParam String level) {
        
        log.info("📋 GET /api/test-results/by-subject/{}?level={}", subject, level);
        
        try {
            List<StudentResultDTO> results = adminReportsService.getResultsBySubject(subject, level);
            log.info("✅ Retour de {} résultats pour {} {}", results.size(), subject, level);
            return ResponseEntity.ok(results);
            
        } catch (Exception e) {
            log.error("❌ Erreur lors de la récupération des résultats par matière: {}", e.getMessage(), e);
            return ResponseEntity.internalServerError().build();
        }
    }

    /**
     * Récupère le rapport détaillé d'un élève pour une matière donnée
     * GET /api/test-results/student/{studentId}?subject={subject}&level={level}
     * 
     * @param studentId ID de l'élève
     * @param subject Matière (Mathématiques, Français, Arabe)
     * @param level Niveau (CE1, CE2, ..., CE6)
     * @return Rapport détaillé de l'élève
     */
    @GetMapping("/student/{studentId}")
    public ResponseEntity<StudentDetailedReportDTO> getStudentReport(
            @PathVariable Long studentId,
            @RequestParam String subject,
            @RequestParam String level) {
        
        log.info("📄 GET /api/test-results/student/{}?subject={}&level={}", studentId, subject, level);
        
        try {
            StudentDetailedReportDTO report = adminReportsService.getStudentReport(studentId, subject, level);
            
            if (report == null) {
                log.warn("⚠️ Aucun résultat trouvé pour l'élève {} en {} {}", studentId, subject, level);
                return ResponseEntity.notFound().build();
            }
            
            log.info("✅ Rapport généré pour l'élève {}", studentId);
            return ResponseEntity.ok(report);
            
        } catch (Exception e) {
            log.error("❌ Erreur lors de la génération du rapport élève: {}", e.getMessage(), e);
            return ResponseEntity.internalServerError().build();
        }
    }
}

