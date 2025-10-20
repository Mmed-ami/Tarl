package com.tarl.assessmentservice.controller;

import com.tarl.assessmentservice.dto.*;
import com.tarl.assessmentservice.service.TestAnalysisService;
import com.tarl.assessmentservice.service.ResultsService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

/**
 * Controller pour la gestion des résultats et statistiques
 * Conforme à la nouvelle logique : analyse détaillée et regroupement
 * Note: CORS est géré par le Gateway
 */
@RestController
@RequestMapping("/api/results")
public class ResultsController {

    @Autowired
    private ResultsService resultsService;

    @Autowired
    private TestAnalysisService testAnalysisService;

    /**
     * Health check pour vérifier que le service est actif
     * GET /api/results
     */
    @GetMapping
    public ResponseEntity<Map<String, Object>> healthCheck() {
        Map<String, Object> response = Map.of(
            "status", "OK",
            "message", "Results service is running",
            "service", "assessment-service",
            "endpoint", "/api/results"
        );
        return ResponseEntity.ok(response);
    }

    /**
     * Récupère les résultats d'un élève
     * GET /api/results/student/{studentId}
     */
    @GetMapping("/student/{studentId}")
    public ResponseEntity<List<TestResultDTO>> getStudentResults(@PathVariable Long studentId) {
        List<TestResultDTO> results = resultsService.getStudentResults(studentId);
        return ResponseEntity.ok(results);
    }

    /**
     * Récupère les statistiques d'une classe
     * GET /api/results/class/{classId}/stats
     */
    @GetMapping("/class/{classId}/stats")
    public ResponseEntity<ClassStatsDTO> getClassStats(@PathVariable Long classId) {
        ClassStatsDTO stats = resultsService.getClassStats(classId);
        return ResponseEntity.ok(stats);
    }

    /**
     * Récupère les statistiques d'une classe par matière
     * GET /api/results/class/{classId}/subject/{subject}/stats
     */
    @GetMapping("/class/{classId}/subject/{subject}/stats")
    public ResponseEntity<SubjectClassStatsDTO> getClassSubjectStats(
            @PathVariable Long classId,
            @PathVariable String subject) {
        
        SubjectClassStatsDTO stats = resultsService.getClassSubjectStats(classId, subject);
        return ResponseEntity.ok(stats);
    }

    /**
     * Récupère les résultats d'un test pour tous les élèves d'une classe
     * GET /api/results/test/{testId}/class/{classId}
     */
    @GetMapping("/test/{testId}/class/{classId}")
    public ResponseEntity<List<TestResultDTO>> getTestResultsForClass(
            @PathVariable Long testId,
            @PathVariable Long classId) {
        
        List<TestResultDTO> results = resultsService.getTestResultsForClass(testId, classId);
        return ResponseEntity.ok(results);
    }

    /**
     * Récupère l'analyse des erreurs par objectif pour une classe
     * GET /api/results/class/{classId}/errors-by-objective
     */
    @GetMapping("/class/{classId}/errors-by-objective")
    public ResponseEntity<Map<String, ErrorAnalysisDTO>> getErrorsByObjective(@PathVariable Long classId) {
        Map<String, ErrorAnalysisDTO> errors = resultsService.getErrorsByObjective(classId);
        return ResponseEntity.ok(errors);
    }

    /**
     * Récupère le profil d'apprentissage d'un élève
     * GET /api/results/student/{studentId}/learning-profile
     */
    @GetMapping("/student/{studentId}/learning-profile")
    public ResponseEntity<LearningProfileDTO> getStudentLearningProfile(@PathVariable Long studentId) {
        LearningProfileDTO profile = resultsService.getStudentLearningProfile(studentId);
        return ResponseEntity.ok(profile);
    }

    /**
     * Récupère les comparaisons de performance entre élèves
     * GET /api/results/class/{classId}/comparisons
     */
    @GetMapping("/class/{classId}/comparisons")
    public ResponseEntity<List<StudentComparisonDTO>> getStudentComparisons(@PathVariable Long classId) {
        List<StudentComparisonDTO> comparisons = resultsService.getStudentComparisons(classId);
        return ResponseEntity.ok(comparisons);
    }

    /**
     * Récupère l'évolution des performances d'un élève
     * GET /api/results/student/{studentId}/progress
     */
    @GetMapping("/student/{studentId}/progress")
    public ResponseEntity<List<ProgressDTO>> getStudentProgress(@PathVariable Long studentId) {
        List<ProgressDTO> progress = resultsService.getStudentProgress(studentId);
        return ResponseEntity.ok(progress);
    }

    /**
     * Récupère les statistiques globales de l'école
     * GET /api/results/school/{schoolId}/global-stats
     */
    @GetMapping("/school/{schoolId}/global-stats")
    public ResponseEntity<GlobalStatsDTO> getGlobalStats(@PathVariable Long schoolId) {
        GlobalStatsDTO stats = resultsService.getGlobalStats(schoolId);
        return ResponseEntity.ok(stats);
    }

    /**
     * Récupère les rapports détaillés par niveau
     * GET /api/results/level/{level}/reports
     */
    @GetMapping("/level/{level}/reports")
    public ResponseEntity<LevelReportDTO> getLevelReports(@PathVariable String level) {
        LevelReportDTO report = resultsService.getLevelReports(level);
        return ResponseEntity.ok(report);
    }

    /**
     * Récupère les données pour l'algorithme de regroupement
     * GET /api/results/class/{classId}/grouping-data
     */
    @GetMapping("/class/{classId}/grouping-data")
    public ResponseEntity<List<StudentFeatureDTO>> getGroupingData(@PathVariable Long classId) {
        List<StudentFeatureDTO> features = testAnalysisService.getStudentFeaturesForGrouping(classId);
        return ResponseEntity.ok(features);
    }

    /**
     * Récupère les métriques de performance par objectif
     * GET /api/results/objective/{objectiveCode}/performance
     */
    @GetMapping("/objective/{objectiveCode}/performance")
    public ResponseEntity<ObjectivePerformanceDTO> getObjectivePerformance(@PathVariable String objectiveCode) {
        ObjectivePerformanceDTO performance = resultsService.getObjectivePerformance(objectiveCode);
        return ResponseEntity.ok(performance);
    }

    /**
     * Exporte les résultats d'une classe en CSV
     * GET /api/results/class/{classId}/export
     */
    @GetMapping("/class/{classId}/export")
    public ResponseEntity<String> exportClassResults(@PathVariable Long classId) {
        String csvData = resultsService.exportClassResultsToCSV(classId);
        return ResponseEntity.ok()
                .header("Content-Type", "text/csv")
                .header("Content-Disposition", "attachment; filename=class_" + classId + "_results.csv")
                .body(csvData);
    }

    /**
     * Récupère les alertes de performance (élèves en difficulté)
     * GET /api/results/alerts/class/{classId}
     */
    @GetMapping("/alerts/class/{classId}")
    public ResponseEntity<List<PerformanceAlertDTO>> getPerformanceAlerts(@PathVariable Long classId) {
        List<PerformanceAlertDTO> alerts = resultsService.getPerformanceAlerts(classId);
        return ResponseEntity.ok(alerts);
    }

    /**
     * Récupère les recommandations pédagogiques pour une classe
     * GET /api/results/class/{classId}/recommendations
     */
    @GetMapping("/class/{classId}/recommendations")
    public ResponseEntity<List<PedagogicalRecommendationDTO>> getPedagogicalRecommendations(@PathVariable Long classId) {
        List<PedagogicalRecommendationDTO> recommendations = resultsService.getPedagogicalRecommendations(classId);
        return ResponseEntity.ok(recommendations);
    }

    /**
     * Récupère le dashboard des résultats pour un professeur
     * GET /api/results/teacher/{teacherId}/dashboard
     */
    @GetMapping("/teacher/{teacherId}/dashboard")
    public ResponseEntity<TeacherDashboardDTO> getTeacherDashboard(@PathVariable Long teacherId) {
        TeacherDashboardDTO dashboard = resultsService.getTeacherDashboard(teacherId);
        return ResponseEntity.ok(dashboard);
    }
}
