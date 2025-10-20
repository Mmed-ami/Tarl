package com.tarl.assessmentservice.controller;

import com.tarl.assessmentservice.dto.*;
import com.tarl.assessmentservice.service.PlacementTestServiceImpl;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import jakarta.validation.Valid;
import java.util.List;

/**
 * Controller pour la gestion administrative des tests de positionnement
 * Utilisé par le frontend pour l'interface d'administration
 * Note: CORS est géré par le Gateway
 */
@RestController
@RequestMapping("/api/positionnement-tests-direct")
@RequiredArgsConstructor
@Slf4j
public class PlacementTestManagementController {

    private final PlacementTestServiceImpl placementTestService;

    /**
     * Récupère les objectifs et questions par niveau et matière
     * GET /api/positionnement-tests-direct/by-level/{level}/{subject}/objectives
     */
    @GetMapping("/by-level/{level}/{subject}/objectives")
    public ResponseEntity<List<ObjectiveDTO>> getObjectivesByLevelAndSubject(
            @PathVariable String level,
            @PathVariable String subject) {
        
        log.info("GET /by-level/{}/{}/objectives", level, subject);
        
        try {
            List<ObjectiveDTO> objectives = placementTestService
                    .getObjectivesByLevelAndSubject(level, subject);
            
            if (objectives.isEmpty()) {
                log.warn("Aucun objectif trouvé pour level={}, subject={}", level, subject);
                return ResponseEntity.ok(List.of()); // Retourner liste vide plutôt que 404
            }
            
            log.info("Retour de {} objectifs", objectives.size());
            return ResponseEntity.ok(objectives);
            
        } catch (Exception e) {
            log.error("Erreur lors de la récupération des objectifs", e);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(List.of());
        }
    }

    /**
     * Récupère un test complet avec objectifs et questions
     * GET /api/positionnement-tests-direct/by-level/{level}/{subject}
     */
    @GetMapping("/by-level/{level}/{subject}")
    public ResponseEntity<PlacementTestDTO> getTestByLevelAndSubject(
            @PathVariable String level,
            @PathVariable String subject) {
        
        log.info("GET /by-level/{}/{}", level, subject);
        
        try {
            PlacementTestDTO test = placementTestService.getTestByLevelAndSubject(level, subject);
            
            if (test == null) {
                return ResponseEntity.notFound().build();
            }
            
            return ResponseEntity.ok(test);
            
        } catch (Exception e) {
            log.error("Erreur lors de la récupération du test", e);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }

    /**
     * Récupère tous les tests actifs
     * GET /api/positionnement-tests-direct/active
     */
    @GetMapping("/active")
    public ResponseEntity<List<PlacementTestDTO>> getAllActiveTests() {
        log.info("GET /active");
        
        try {
            List<PlacementTestDTO> tests = placementTestService.getAllActiveTests();
            return ResponseEntity.ok(tests);
        } catch (Exception e) {
            log.error("Erreur lors de la récupération des tests actifs", e);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(List.of());
        }
    }

    /**
     * Récupère les tests disponibles pour un niveau
     * GET /api/positionnement-tests-direct/level/{level}
     */
    @GetMapping("/level/{level}")
    public ResponseEntity<List<PlacementTestDTO>> getTestsByLevel(@PathVariable String level) {
        log.info("GET /level/{}", level);
        
        try {
            List<PlacementTestDTO> tests = placementTestService.getAvailableTests(level);
            return ResponseEntity.ok(tests);
        } catch (Exception e) {
            log.error("Erreur lors de la récupération des tests du niveau {}", level, e);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(List.of());
        }
    }

    /**
     * Crée un nouveau test
     * POST /api/positionnement-tests-direct/tests
     */
    @PostMapping("/tests")
    public ResponseEntity<PlacementTestDTO> createTest(@Valid @RequestBody CreateTestDTO createDTO) {
        log.info("POST /tests - Création d'un test: {}", createDTO);
        
        try {
            PlacementTestDTO test = placementTestService.createTest(createDTO);
            return ResponseEntity.status(HttpStatus.CREATED).body(test);
        } catch (IllegalArgumentException e) {
            log.error("Erreur de validation: {}", e.getMessage());
            return ResponseEntity.badRequest().build();
        } catch (Exception e) {
            log.error("Erreur lors de la création du test", e);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }

    /**
     * Met à jour un test
     * PUT /api/positionnement-tests-direct/tests/{testId}
     */
    @PutMapping("/tests/{testId}")
    public ResponseEntity<PlacementTestDTO> updateTest(
            @PathVariable Long testId,
            @Valid @RequestBody UpdateTestDTO updateDTO) {
        
        log.info("PUT /tests/{}", testId);
        
        try {
            PlacementTestDTO test = placementTestService.updateTest(testId, updateDTO);
            return ResponseEntity.ok(test);
        } catch (IllegalArgumentException e) {
            log.error("Test non trouvé: {}", e.getMessage());
            return ResponseEntity.notFound().build();
        } catch (Exception e) {
            log.error("Erreur lors de la mise à jour du test", e);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }

    /**
     * Supprime un test
     * DELETE /api/positionnement-tests-direct/tests/{testId}
     */
    @DeleteMapping("/tests/{testId}")
    public ResponseEntity<Void> deleteTest(@PathVariable Long testId) {
        log.info("DELETE /tests/{}", testId);
        
        try {
            placementTestService.deleteTest(testId);
            return ResponseEntity.noContent().build();
        } catch (IllegalArgumentException e) {
            log.error("Test non trouvé: {}", e.getMessage());
            return ResponseEntity.notFound().build();
        } catch (Exception e) {
            log.error("Erreur lors de la suppression du test", e);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }

    /**
     * Crée un nouvel objectif pour un test
     * POST /api/positionnement-tests-direct/tests/{testId}/objectives
     */
    @PostMapping("/tests/{testId}/objectives")
    public ResponseEntity<ObjectiveDTO> createObjective(
            @PathVariable Long testId,
            @Valid @RequestBody CreateObjectiveDTO createDTO) {
        
        log.info("POST /tests/{}/objectives", testId);
        
        try {
            ObjectiveDTO objective = placementTestService.createObjective(testId, createDTO);
            return ResponseEntity.status(HttpStatus.CREATED).body(objective);
        } catch (IllegalArgumentException e) {
            log.error("Erreur: {}", e.getMessage());
            return ResponseEntity.badRequest().build();
        } catch (Exception e) {
            log.error("Erreur lors de la création de l'objectif", e);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }

    /**
     * Met à jour un objectif
     * PUT /api/positionnement-tests-direct/objectives/{objectiveId}
     */
    @PutMapping("/objectives/{objectiveId}")
    public ResponseEntity<ObjectiveDTO> updateObjective(
            @PathVariable Long objectiveId,
            @Valid @RequestBody UpdateObjectiveDTO updateDTO) {
        
        log.info("PUT /objectives/{}", objectiveId);
        
        try {
            ObjectiveDTO objective = placementTestService.updateObjective(objectiveId, updateDTO);
            return ResponseEntity.ok(objective);
        } catch (IllegalArgumentException e) {
            log.error("Objectif non trouvé: {}", e.getMessage());
            return ResponseEntity.notFound().build();
        } catch (Exception e) {
            log.error("Erreur lors de la mise à jour de l'objectif", e);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }

    /**
     * Supprime un objectif
     * DELETE /api/positionnement-tests-direct/objectives/{objectiveId}
     */
    @DeleteMapping("/objectives/{objectiveId}")
    public ResponseEntity<Void> deleteObjective(@PathVariable Long objectiveId) {
        log.info("DELETE /objectives/{}", objectiveId);
        
        try {
            placementTestService.deleteObjective(objectiveId);
            return ResponseEntity.noContent().build();
        } catch (IllegalArgumentException e) {
            log.error("Objectif non trouvé: {}", e.getMessage());
            return ResponseEntity.notFound().build();
        } catch (Exception e) {
            log.error("Erreur lors de la suppression de l'objectif", e);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }

    /**
     * Crée une nouvelle question pour un objectif
     * POST /api/positionnement-tests-direct/objectives/{objectiveId}/questions
     */
    @PostMapping("/objectives/{objectiveId}/questions")
    public ResponseEntity<QuestionDTO> createQuestion(
            @PathVariable Long objectiveId,
            @Valid @RequestBody CreateQuestionDTO createDTO) {
        
        log.info("POST /objectives/{}/questions", objectiveId);
        
        try {
            QuestionDTO question = placementTestService.createQuestion(objectiveId, createDTO);
            return ResponseEntity.status(HttpStatus.CREATED).body(question);
        } catch (IllegalArgumentException e) {
            log.error("Erreur: {}", e.getMessage());
            return ResponseEntity.badRequest().build();
        } catch (Exception e) {
            log.error("Erreur lors de la création de la question", e);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }

    /**
     * Met à jour une question
     * PUT /api/positionnement-tests-direct/questions/{questionId}
     */
    @PutMapping("/questions/{questionId}")
    public ResponseEntity<QuestionDTO> updateQuestion(
            @PathVariable Long questionId,
            @Valid @RequestBody UpdateQuestionDTO updateDTO) {
        
        log.info("PUT /questions/{}", questionId);
        
        try {
            QuestionDTO question = placementTestService.updateQuestion(questionId, updateDTO);
            return ResponseEntity.ok(question);
        } catch (IllegalArgumentException e) {
            log.error("Question non trouvée: {}", e.getMessage());
            return ResponseEntity.notFound().build();
        } catch (Exception e) {
            log.error("Erreur lors de la mise à jour de la question", e);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }

    /**
     * Supprime une question
     * DELETE /api/positionnement-tests-direct/questions/{questionId}
     */
    @DeleteMapping("/questions/{questionId}")
    public ResponseEntity<Void> deleteQuestion(@PathVariable Long questionId) {
        log.info("DELETE /questions/{}", questionId);
        
        try {
            placementTestService.deleteQuestion(questionId);
            return ResponseEntity.noContent().build();
        } catch (IllegalArgumentException e) {
            log.error("Question non trouvée: {}", e.getMessage());
            return ResponseEntity.notFound().build();
        } catch (Exception e) {
            log.error("Erreur lors de la suppression de la question", e);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }
}

