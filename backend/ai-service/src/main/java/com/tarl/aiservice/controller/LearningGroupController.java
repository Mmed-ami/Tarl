package com.tarl.aiservice.controller;

import com.tarl.aiservice.dto.*;
import com.tarl.aiservice.service.GroupingAlgorithmService;
import com.tarl.aiservice.service.LearningGroupService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import jakarta.validation.Valid;
import java.util.List;

/**
 * Controller pour la gestion des groupes d'apprentissage
 * Conforme à la nouvelle logique : 3 parcours (Renforcement, Standard, Approfondissement)
 */
@RestController
@RequestMapping("/api/ai/learning-groups")
@CrossOrigin(origins = {"http://localhost:3000", "http://localhost:5173"})
public class LearningGroupController {

    @Autowired
    private LearningGroupService learningGroupService;

    @Autowired
    private GroupingAlgorithmService groupingAlgorithmService;

    /**
     * Crée automatiquement les groupes d'apprentissage via K-Means
     * POST /api/ai/learning-groups/create
     */
    @PostMapping("/create")
    public ResponseEntity<GroupingResultDTO> createGroups(@Valid @RequestBody GroupingRequestDTO request) {
        GroupingResultDTO result = learningGroupService.createGroups(request);
        return ResponseEntity.ok(result);
    }

    /**
     * Récupère les groupes d'apprentissage d'une classe
     * GET /api/ai/learning-groups
     */
    @GetMapping
    public ResponseEntity<List<LearningGroupDTO>> getGroups(
            @RequestParam Long classId,
            @RequestParam String subject,
            @RequestParam String level) {
        
        List<LearningGroupDTO> groups = learningGroupService.getGroupsByClass(classId);
        return ResponseEntity.ok(groups);
    }

    /**
     * Récupère un groupe spécifique
     * GET /api/ai/learning-groups/{groupId}
     */
    @GetMapping("/{groupId}")
    public ResponseEntity<LearningGroupDTO> getGroup(@PathVariable Long groupId) {
        LearningGroupDTO group = learningGroupService.getGroup(groupId);
        if (group == null) {
            return ResponseEntity.notFound().build();
        }
        return ResponseEntity.ok(group);
    }

    /**
     * Met à jour la composition d'un groupe (modification manuelle)
     * PUT /api/ai/learning-groups/{groupId}/students
     */
    @PutMapping("/{groupId}/students")
    public ResponseEntity<LearningGroupDTO> updateGroupStudents(
            @PathVariable Long groupId,
            @Valid @RequestBody UpdateGroupStudentsDTO updateRequest) {
        
        LearningGroupDTO group = learningGroupService.updateGroupStudents(groupId, updateRequest);
        return ResponseEntity.ok(group);
    }

    /**
     * Déplace un élève d'un groupe à un autre
     * POST /api/ai/learning-groups/move-student
     */
    @PostMapping("/move-student")
    public ResponseEntity<Void> moveStudent(@Valid @RequestBody MoveStudentDTO moveRequest) {
        learningGroupService.moveStudent(
            moveRequest.getToGroupId(),
            moveRequest
        );
        return ResponseEntity.ok().build();
    }

    /**
     * Récupère les élèves d'un groupe
     * GET /api/ai/learning-groups/{groupId}/students
     */
    @GetMapping("/{groupId}/students")
    public ResponseEntity<List<StudentDTO>> getGroupStudents(@PathVariable Long groupId) {
        List<StudentDTO> students = learningGroupService.getGroupStudents(groupId);
        return ResponseEntity.ok(students);
    }

    /**
     * Récupère les statistiques d'un groupe
     * GET /api/ai/learning-groups/{groupId}/stats
     */
    @GetMapping("/{groupId}/stats")
    public ResponseEntity<GroupStatsDTO> getGroupStats(@PathVariable Long groupId) {
        GroupStatsDTO stats = learningGroupService.getGroupStats(groupId);
        return ResponseEntity.ok(stats);
    }

    /**
     * Récupère le profil d'apprentissage d'un groupe
     * GET /api/ai/learning-groups/{groupId}/learning-profile
     */
    @GetMapping("/{groupId}/learning-profile")
    public ResponseEntity<GroupLearningProfileDTO> getGroupLearningProfile(@PathVariable Long groupId) {
        GroupLearningProfileDTO profile = learningGroupService.getGroupLearningProfile(groupId);
        return ResponseEntity.ok(profile);
    }

    /**
     * Récupère les recommandations pédagogiques pour un groupe
     * GET /api/ai/learning-groups/{groupId}/recommendations
     */
    @GetMapping("/{groupId}/recommendations")
    public ResponseEntity<List<GroupRecommendationDTO>> getGroupRecommendations(@PathVariable Long groupId) {
        List<GroupRecommendationDTO> recommendations = learningGroupService.getGroupRecommendations(groupId);
        return ResponseEntity.ok(recommendations);
    }

    /**
     * Supprime un groupe d'apprentissage
     * DELETE /api/ai/learning-groups/{groupId}
     */
    @DeleteMapping("/{groupId}")
    public ResponseEntity<Void> deleteGroup(@PathVariable Long groupId) {
        learningGroupService.deleteGroup(groupId);
        return ResponseEntity.ok().build();
    }

    /**
     * Archive un groupe d'apprentissage
     * PUT /api/ai/learning-groups/{groupId}/archive
     */
    // @PutMapping("/{groupId}/archive")
    // public ResponseEntity<Void> archiveGroup(@PathVariable Long groupId) {
    //     learningGroupService.archiveGroup(groupId);
    //     return ResponseEntity.ok().build();
    // }

    /**
     * Récupère l'historique des regroupements
     * GET /api/ai/learning-groups/class/{classId}/history
     */
    @GetMapping("/class/{classId}/history")
    public ResponseEntity<List<GroupingHistoryDTO>> getGroupingHistory(@PathVariable Long classId) {
        List<GroupingHistoryDTO> history = learningGroupService.getGroupingHistory(classId);
        return ResponseEntity.ok(history);
    }

    /**
     * Valide la qualité d'un regroupement
     * GET /api/ai/learning-groups/class/{classId}/validation
     */
    @GetMapping("/class/{classId}/validation")
    public ResponseEntity<GroupingValidationDTO> validateGrouping(@PathVariable Long classId) {
        GroupingValidationDTO validation = learningGroupService.validateGrouping(classId);
        return ResponseEntity.ok(validation);
    }

    /**
     * Récupère les métriques de l'algorithme de regroupement
     * GET /api/ai/learning-groups/algorithm/metrics
     */
    @GetMapping("/algorithm/metrics")
    public ResponseEntity<AlgorithmMetricsDTO> getAlgorithmMetrics(
            @RequestParam Long classId,
            @RequestParam String subject,
            @RequestParam String algorithmType) {
        
        AlgorithmMetricsDTO metrics = learningGroupService.getAlgorithmMetrics(classId);
        return ResponseEntity.ok(metrics);
    }

    /**
     * Compare différents algorithmes de regroupement
     * POST /api/ai/learning-groups/compare-algorithms
     */
    @PostMapping("/compare-algorithms")
    public ResponseEntity<AlgorithmComparisonDTO> compareAlgorithms(@Valid @RequestBody AlgorithmComparisonRequestDTO request) {
        AlgorithmComparisonDTO comparison = learningGroupService.compareAlgorithms(request);
        return ResponseEntity.ok(comparison);
    }

    /**
     * Récupère les données brutes pour l'analyse (debugging)
     * GET /api/ai/learning-groups/class/{classId}/raw-data
     */
    @GetMapping("/class/{classId}/raw-data")
    public ResponseEntity<RawGroupingDataDTO> getRawGroupingData(@PathVariable Long classId) {
        RawGroupingDataDTO rawData = learningGroupService.getRawGroupingData(classId);
        return ResponseEntity.ok(rawData);
    }

    /**
     * Force un nouveau regroupement (ignore les groupes existants)
     * POST /api/ai/learning-groups/class/{classId}/regroup
     */
    @PostMapping("/class/{classId}/regroup")
    public ResponseEntity<GroupingResultDTO> forceRegroup(
            @PathVariable Long classId,
            @Valid @RequestBody RegroupRequestDTO request) {
        
        GroupingResultDTO result = learningGroupService.regroupStudents(request);
        return ResponseEntity.ok(result);
    }
}
