package com.tarl.assessmentservice.controller;

import com.tarl.assessmentservice.dto.*;
import com.tarl.assessmentservice.service.PlacementTestService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * Controller pour l'alias /api/placement-tests
 * Redirige vers PlacementTestService (même logique que PlacementTestController)
 * Permet la compatibilité avec les deux routes : /api/tests et /api/placement-tests
 */
@RestController
@RequestMapping("/api/placement-tests")
public class PlacementTestAliasController {

    @Autowired
    private PlacementTestService placementTestService;

    /**
     * Récupère tous les tests disponibles
     * GET /api/placement-tests
     */
    @GetMapping
    public ResponseEntity<List<PlacementTestDTO>> getAllTests() {
        List<PlacementTestDTO> tests = placementTestService.getAllTests();
        return ResponseEntity.ok(tests);
    }

    /**
     * Récupère un test par niveau et matière
     * GET /api/placement-tests/by-level/{level}/by-subject/{subject}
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
     * GET /api/placement-tests/{testId}/questions
     */
    @GetMapping("/{testId}/questions")
    public ResponseEntity<List<QuestionDTO>> getTestQuestions(@PathVariable Long testId) {
        List<QuestionDTO> questions = placementTestService.getTestQuestions(testId);
        return ResponseEntity.ok(questions);
    }

    /**
     * Récupère les tests disponibles pour un niveau
     * GET /api/placement-tests/available/{level}
     */
    @GetMapping("/available/{level}")
    public ResponseEntity<List<PlacementTestDTO>> getAvailableTests(@PathVariable String level) {
        List<PlacementTestDTO> tests = placementTestService.getAvailableTests(level);
        return ResponseEntity.ok(tests);
    }

    /**
     * Récupère les statistiques d'un test
     * GET /api/placement-tests/{testId}/stats
     */
    @GetMapping("/{testId}/stats")
    public ResponseEntity<TestStatsDTO> getTestStats(@PathVariable Long testId) {
        TestStatsDTO stats = placementTestService.getTestStats(testId);
        return ResponseEntity.ok(stats);
    }
}

