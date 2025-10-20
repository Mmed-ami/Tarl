package com.tarl.assessmentservice.controller;

import com.tarl.assessmentservice.dto.*;
import com.tarl.assessmentservice.service.TestAnalysisService;
import com.tarl.assessmentservice.service.PlacementTestService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import jakarta.validation.Valid;
import java.util.List;

/**
 * Controller pour la gestion des tests de positionnement
 * Conforme à la nouvelle logique : tests spécifiques par niveau/matière
 * Note: CORS est géré par le Gateway
 */
@RestController
@RequestMapping("/api/tests")
public class PlacementTestController {

    @Autowired
    private PlacementTestService placementTestService;

    @Autowired
    private TestAnalysisService testAnalysisService;

    /**
     * Récupère tous les tests disponibles
     * GET /api/tests
     */
    @GetMapping
    public ResponseEntity<List<PlacementTestDTO>> getAllTests() {
        List<PlacementTestDTO> tests = placementTestService.getAllTests();
        return ResponseEntity.ok(tests);
    }

    /**
     * Récupère un test par niveau et matière
     * GET /api/tests/by-level/{level}/by-subject/{subject}
     */
    @GetMapping("/by-level/{level}/by-subject/{subject}")
    public ResponseEntity<PlacementTestDTO> getTestByLevelAndSubject(
            @PathVariable String level,
            @PathVariable String subject) {
        
        PlacementTestDTO test = placementTestService.getTestByLevelAndSubject(level, subject);
        if (test == null) {
            return ResponseEntity.notFound().build();
        }
        return ResponseEntity.ok(test);
    }

    /**
     * Récupère toutes les questions d'un test
     * GET /api/tests/{testId}/questions
     */
    @GetMapping("/{testId}/questions")
    public ResponseEntity<List<QuestionDTO>> getTestQuestions(@PathVariable Long testId) {
        List<QuestionDTO> questions = placementTestService.getTestQuestions(testId);
        return ResponseEntity.ok(questions);
    }

    /**
     * Soumet un test complet avec analyse détaillée
     * POST /api/tests/{testId}/submit
     */
    @PostMapping("/{testId}/submit")
    public ResponseEntity<TestResultSummaryDTO> submitTest(
            @PathVariable Long testId,
            @Valid @RequestBody TestSubmissionDTO submission) {
        
        TestResultSummaryDTO result = testAnalysisService.saveAndAnalyzeTest(testId, submission);
        return ResponseEntity.ok(result);
    }

    /**
     * Récupère les résultats d'un élève pour un test
     * GET /api/tests/{testId}/results/{studentId}
     */
    @GetMapping("/{testId}/results/{studentId}")
    public ResponseEntity<TestResultDTO> getTestResults(
            @PathVariable Long testId,
            @PathVariable Long studentId) {
        
        TestResultDTO result = testAnalysisService.getTestResult(testId, studentId);
        if (result == null) {
            return ResponseEntity.notFound().build();
        }
        return ResponseEntity.ok(result);
    }

    /**
     * Récupère l'historique des tests d'un élève
     * GET /api/tests/student/{studentId}/history
     */
    @GetMapping("/student/{studentId}/history")
    public ResponseEntity<List<TestResultDTO>> getStudentTestHistory(@PathVariable Long studentId) {
        List<TestResultDTO> history = testAnalysisService.getStudentTestHistory(studentId);
        return ResponseEntity.ok(history);
    }

    /**
     * Récupère les tests disponibles par niveau
     * GET /api/tests/available/{level}
     */
    @GetMapping("/available/{level}")
    public ResponseEntity<List<PlacementTestDTO>> getAvailableTests(@PathVariable String level) {
        List<PlacementTestDTO> tests = placementTestService.getAvailableTests(level);
        return ResponseEntity.ok(tests);
    }

    /**
     * Récupère les statistiques d'un test
     * GET /api/tests/{testId}/stats
     */
    @GetMapping("/{testId}/stats")
    public ResponseEntity<TestStatsDTO> getTestStats(@PathVariable Long testId) {
        TestStatsDTO stats = testAnalysisService.getTestStats(testId);
        return ResponseEntity.ok(stats);
    }

    /**
     * Crée un nouveau test (admin/professeur)
     * POST /api/tests/create
     */
    @PostMapping("/create")
    public ResponseEntity<PlacementTestDTO> createTest(@Valid @RequestBody CreateTestDTO createTestDTO) {
        PlacementTestDTO test = placementTestService.createTest(createTestDTO);
        return ResponseEntity.ok(test);
    }

    /**
     * Met à jour un test existant
     * PUT /api/tests/{testId}
     */
    @PutMapping("/{testId}")
    public ResponseEntity<PlacementTestDTO> updateTest(
            @PathVariable Long testId,
            @Valid @RequestBody UpdateTestDTO updateTestDTO) {
        
        PlacementTestDTO test = placementTestService.updateTest(testId, updateTestDTO);
        return ResponseEntity.ok(test);
    }

    /**
     * Supprime un test
     * DELETE /api/tests/{testId}
     */
    @DeleteMapping("/{testId}")
    public ResponseEntity<Void> deleteTest(@PathVariable Long testId) {
        placementTestService.deleteTest(testId);
        return ResponseEntity.ok().build();
    }

    /**
     * Vérifie si un élève a déjà passé un test
     * GET /api/tests/{testId}/check-completed/{studentId}
     */
    @GetMapping("/{testId}/check-completed/{studentId}")
    public ResponseEntity<Boolean> checkIfTestCompleted(
            @PathVariable Long testId,
            @PathVariable Long studentId) {
        
        boolean hasCompleted = testAnalysisService.hasStudentCompletedTest(testId, studentId);
        return ResponseEntity.ok(hasCompleted);
    }

    /**
     * Récupère tous les résultats de tests (pour le directeur)
     * GET /api/tests/all-results
     */
    @GetMapping("/all-results")
    public ResponseEntity<List<TestResultDTO>> getAllTestResults() {
        List<TestResultDTO> results = testAnalysisService.getAllTestResults();
        return ResponseEntity.ok(results);
    }

    /**
     * Récupère les résultats de tests filtrés par matière
     * GET /api/tests/results-by-subject/{subject}
     */
    @GetMapping("/results-by-subject/{subject}")
    public ResponseEntity<List<TestResultDTO>> getResultsBySubject(@PathVariable String subject) {
        List<TestResultDTO> results = testAnalysisService.getResultsBySubject(subject);
        return ResponseEntity.ok(results);
    }

    /**
     * Récupère les résultats de tests filtrés par niveau
     * GET /api/tests/results-by-level/{level}
     */
    @GetMapping("/results-by-level/{level}")
    public ResponseEntity<List<TestResultDTO>> getResultsByLevel(@PathVariable String level) {
        List<TestResultDTO> results = testAnalysisService.getResultsByLevel(level);
        return ResponseEntity.ok(results);
    }

    /**
     * Récupère les objectifs d'un test
     * GET /api/tests/{testId}/objectives
     */
    @GetMapping("/{testId}/objectives")
    public ResponseEntity<List<ObjectiveDTO>> getTestObjectives(@PathVariable Long testId) {
        List<ObjectiveDTO> objectives = placementTestService.getTestObjectives(testId);
        return ResponseEntity.ok(objectives);
    }

    /**
     * Récupère les détails des réponses d'un élève
     * GET /api/tests/{testId}/student/{studentId}/details
     */
    @GetMapping("/{testId}/student/{studentId}/details")
    public ResponseEntity<List<StudentAnswerDetailDTO>> getStudentAnswerDetails(
            @PathVariable Long testId,
            @PathVariable Long studentId) {
        
        List<StudentAnswerDetailDTO> details = testAnalysisService.getStudentAnswerDetails(testId, studentId);
        return ResponseEntity.ok(details);
    }
}
