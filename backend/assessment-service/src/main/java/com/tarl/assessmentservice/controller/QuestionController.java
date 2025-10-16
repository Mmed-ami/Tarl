package com.tarl.assessmentservice.controller;

import com.tarl.assessmentservice.dto.*;
import com.tarl.assessmentservice.service.QuestionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import jakarta.validation.Valid;
import java.util.List;

/**
 * Controller pour la gestion des questions
 * Conforme à la nouvelle logique : 3 questions par objectif (easy/medium/hard)
 */
@RestController
@RequestMapping("/api/questions")
@CrossOrigin(origins = {"http://localhost:3000", "http://localhost:5173"})
public class QuestionController {

    @Autowired
    private QuestionService questionService;

    /**
     * Récupère toutes les questions d'un test
     * GET /api/questions/test/{testId}
     */
    @GetMapping("/test/{testId}")
    public ResponseEntity<List<QuestionDTO>> getQuestionsByTest(@PathVariable Long testId) {
        List<QuestionDTO> questions = questionService.getQuestionsByTest(testId);
        return ResponseEntity.ok(questions);
    }

    /**
     * Récupère les questions d'un objectif spécifique
     * GET /api/questions/objective/{objectiveId}
     */
    @GetMapping("/objective/{objectiveId}")
    public ResponseEntity<List<QuestionDTO>> getQuestionsByObjective(@PathVariable Long objectiveId) {
        List<QuestionDTO> questions = questionService.getQuestionsByObjective(objectiveId);
        return ResponseEntity.ok(questions);
    }

    /**
     * Récupère les questions par niveau de difficulté
     * GET /api/questions/test/{testId}/difficulty/{difficulty}
     */
    @GetMapping("/test/{testId}/difficulty/{difficulty}")
    public ResponseEntity<List<QuestionDTO>> getQuestionsByDifficulty(
            @PathVariable Long testId,
            @PathVariable String difficulty) {
        
        List<QuestionDTO> questions = questionService.getQuestionsByDifficulty(testId, difficulty);
        return ResponseEntity.ok(questions);
    }

    /**
     * Récupère une question spécifique
     * GET /api/questions/{questionId}
     */
    @GetMapping("/{questionId}")
    public ResponseEntity<QuestionDTO> getQuestion(@PathVariable Long questionId) {
        QuestionDTO question = questionService.getQuestion(questionId);
        if (question == null) {
            return ResponseEntity.notFound().build();
        }
        return ResponseEntity.ok(question);
    }

    /**
     * Crée une nouvelle question
     * POST /api/questions/create
     */
    @PostMapping("/create")
    public ResponseEntity<QuestionDTO> createQuestion(@Valid @RequestBody CreateQuestionDTO createQuestionDTO) {
        QuestionDTO question = questionService.createQuestion(createQuestionDTO);
        return ResponseEntity.ok(question);
    }

    /**
     * Met à jour une question existante
     * PUT /api/questions/{questionId}
     */
    @PutMapping("/{questionId}")
    public ResponseEntity<QuestionDTO> updateQuestion(
            @PathVariable Long questionId,
            @Valid @RequestBody UpdateQuestionDTO updateQuestionDTO) {
        
        QuestionDTO question = questionService.updateQuestion(questionId, updateQuestionDTO);
        return ResponseEntity.ok(question);
    }

    /**
     * Supprime une question
     * DELETE /api/questions/{questionId}
     */
    @DeleteMapping("/{questionId}")
    public ResponseEntity<Void> deleteQuestion(@PathVariable Long questionId) {
        questionService.deleteQuestion(questionId);
        return ResponseEntity.ok().build();
    }

    /**
     * Récupère les questions par type d'erreur
     * GET /api/questions/error-type/{errorType}
     */
    @GetMapping("/error-type/{errorType}")
    public ResponseEntity<List<QuestionDTO>> getQuestionsByErrorType(@PathVariable String errorType) {
        List<QuestionDTO> questions = questionService.getQuestionsByErrorType(errorType);
        return ResponseEntity.ok(questions);
    }

    /**
     * Récupère les questions par code d'objectif
     * GET /api/questions/objective-code/{objectiveCode}
     */
    @GetMapping("/objective-code/{objectiveCode}")
    public ResponseEntity<List<QuestionDTO>> getQuestionsByObjectiveCode(@PathVariable String objectiveCode) {
        List<QuestionDTO> questions = questionService.getQuestionsByObjectiveCode(objectiveCode);
        return ResponseEntity.ok(questions);
    }

    /**
     * Recherche de questions par critères multiples
     * GET /api/questions/search
     */
    @GetMapping("/search")
    public ResponseEntity<List<QuestionDTO>> searchQuestions(
            @RequestParam(required = false) Long testId,
            @RequestParam(required = false) Long objectiveId,
            @RequestParam(required = false) String difficulty,
            @RequestParam(required = false) String errorType,
            @RequestParam(required = false) String objectiveCode) {
        
        List<QuestionDTO> questions = questionService.searchQuestions(testId, objectiveId, difficulty, errorType, objectiveCode);
        return ResponseEntity.ok(questions);
    }

    /**
     * Récupère les statistiques d'une question
     * GET /api/questions/{questionId}/stats
     */
    @GetMapping("/{questionId}/stats")
    public ResponseEntity<QuestionStatsDTO> getQuestionStats(@PathVariable Long questionId) {
        QuestionStatsDTO stats = questionService.getQuestionStats(questionId);
        return ResponseEntity.ok(stats);
    }

    /**
     * Duplique une question pour un autre test/objectif
     * POST /api/questions/{questionId}/duplicate
     */
    @PostMapping("/{questionId}/duplicate")
    public ResponseEntity<QuestionDTO> duplicateQuestion(
            @PathVariable Long questionId,
            @Valid @RequestBody DuplicateQuestionDTO duplicateQuestionDTO) {
        
        QuestionDTO question = questionService.duplicateQuestion(questionId, duplicateQuestionDTO);
        return ResponseEntity.ok(question);
    }

    /**
     * Valide une réponse à une question
     * POST /api/questions/{questionId}/validate
     */
    @PostMapping("/{questionId}/validate")
    public ResponseEntity<AnswerValidationDTO> validateAnswer(
            @PathVariable Long questionId,
            @Valid @RequestBody AnswerValidationRequestDTO answerRequest) {
        
        AnswerValidationDTO validation = questionService.validateAnswer(questionId, answerRequest);
        return ResponseEntity.ok(validation);
    }
}
