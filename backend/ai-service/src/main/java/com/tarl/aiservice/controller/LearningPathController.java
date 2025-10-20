package com.tarl.aiservice.controller;

import com.tarl.aiservice.dto.*;
import com.tarl.aiservice.service.LearningPathService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Contrôleur REST pour gérer les parcours d'apprentissage
 */
@RestController
@RequestMapping("/api/learning-paths")
public class LearningPathController {
    
    @Autowired
    private LearningPathService learningPathService;
    
    /**
     * GET /api/learning-paths/{id}
     * Récupérer un parcours d'apprentissage par ID
     */
    @GetMapping("/{id}")
    public ResponseEntity<LearningPathDTO> getLearningPath(@PathVariable Long id) {
        try {
            LearningPathDTO learningPath = learningPathService.getLearningPath(id);
            return ResponseEntity.ok(learningPath);
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        }
    }
    
    /**
     * GET /api/learning-paths/user/{userId}
     * Récupérer tous les parcours d'un utilisateur
     */
    @GetMapping("/user/{userId}")
    public ResponseEntity<List<LearningPathDTO>> getLearningPathsByUserId(@PathVariable Long userId) {
        try {
            List<LearningPathDTO> paths = learningPathService.getLearningPathsByUserId(userId);
            return ResponseEntity.ok(paths);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }
    
    /**
     * GET /api/learning-paths/student/{studentId}
     * Récupérer tous les parcours d'un étudiant par studentId
     */
    @GetMapping("/student/{studentId}")
    public ResponseEntity<List<LearningPathDTO>> getLearningPathsByStudentId(@PathVariable Long studentId) {
        try {
            List<LearningPathDTO> paths = learningPathService.getLearningPathsByStudentId(studentId);
            return ResponseEntity.ok(paths);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }
    
    /**
     * GET /api/learning-paths?classId=X&subject=Y&level=Z
     * Récupérer les parcours d'apprentissage filtrés par classe, matière et niveau
     */
    @GetMapping
    public ResponseEntity<List<LearningPathDTO>> getLearningPathsByFilters(
            @RequestParam(required = false) Long classId,
            @RequestParam(required = false) String subject,
            @RequestParam(required = false) String level) {
        try {
            List<LearningPathDTO> paths = learningPathService.getLearningPathsByFilters(classId, subject, level);
            return ResponseEntity.ok(paths);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }
    
    /**
     * POST /api/learning-paths
     * Créer un nouveau parcours d'apprentissage
     */
    @PostMapping
    public ResponseEntity<LearningPathDTO> createLearningPath(
            @RequestBody CreateLearningPathRequest request) {
        try {
            LearningPathDTO learningPath = learningPathService.createLearningPath(request);
            return ResponseEntity.status(HttpStatus.CREATED).body(learningPath);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).build();
        }
    }
    
    /**
     * PUT /api/learning-paths/{id}
     * Mettre à jour un parcours d'apprentissage
     */
    @PutMapping("/{id}")
    public ResponseEntity<LearningPathDTO> updateLearningPath(
            @PathVariable Long id,
            @RequestBody UpdateLearningPathRequest request) {
        try {
            LearningPathDTO learningPath = learningPathService.updateLearningPath(id, request);
            return ResponseEntity.ok(learningPath);
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        }
    }
    
    /**
     * PUT /api/learning-paths/student/{studentId}
     * Mettre à jour le parcours actif d'un étudiant
     */
    @PutMapping("/student/{studentId}")
    public ResponseEntity<LearningPathDTO> updateStudentActiveLearningPath(
            @PathVariable Long studentId,
            @RequestBody UpdateLearningPathRequest request) {
        try {
            // Récupérer le parcours actif de l'étudiant
            List<LearningPathDTO> paths = learningPathService.getLearningPathsByStudentId(studentId);
            if (paths.isEmpty()) {
                return ResponseEntity.notFound().build();
            }
            
            // Mettre à jour le premier parcours actif
            LearningPathDTO activePath = paths.stream()
                .filter(p -> "ACTIVE".equals(p.getStatus()))
                .findFirst()
                .orElse(paths.get(0));
            
            LearningPathDTO updated = learningPathService.updateLearningPath(activePath.getId(), request);
            return ResponseEntity.ok(updated);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }
    
    /**
     * DELETE /api/learning-paths/{id}
     * Supprimer un parcours d'apprentissage
     */
    @DeleteMapping("/{id}")
    public ResponseEntity<Map<String, String>> deleteLearningPath(@PathVariable Long id) {
        try {
            learningPathService.deleteLearningPath(id);
            Map<String, String> response = new HashMap<>();
            response.put("message", "Parcours d'apprentissage supprimé avec succès");
            return ResponseEntity.ok(response);
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        }
    }
    
    /**
     * GET /api/learning-paths/{learningPathId}/steps
     * Récupérer les étapes d'un parcours
     */
    @GetMapping("/{learningPathId}/steps")
    public ResponseEntity<List<PathStepDTO>> getPathSteps(@PathVariable Long learningPathId) {
        try {
            List<PathStepDTO> steps = learningPathService.getPathSteps(learningPathId);
            return ResponseEntity.ok(steps);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }
    
    /**
     * POST /api/learning-paths/student/{studentId}/step/{stepId}/complete
     * Marquer une étape comme complétée
     */
    @PostMapping("/student/{studentId}/step/{stepId}/complete")
    public ResponseEntity<PathStepDTO> completeStep(
            @PathVariable Long studentId,
            @PathVariable Long stepId,
            @RequestParam(required = false, defaultValue = "0") Double score) {
        try {
            // Récupérer le parcours actif de l'étudiant
            List<LearningPathDTO> paths = learningPathService.getLearningPathsByStudentId(studentId);
            if (paths.isEmpty()) {
                return ResponseEntity.notFound().build();
            }
            
            LearningPathDTO activePath = paths.stream()
                .filter(p -> "ACTIVE".equals(p.getStatus()))
                .findFirst()
                .orElse(paths.get(0));
            
            PathStepDTO step = learningPathService.completeStep(activePath.getId(), stepId, score);
            return ResponseEntity.ok(step);
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }
    
    /**
     * GET /api/learning-paths/student/{studentId}/progress
     * Récupérer la progression d'un étudiant
     */
    @GetMapping("/student/{studentId}/progress")
    public ResponseEntity<ProgressDTO> getStudentProgress(@PathVariable Long studentId) {
        try {
            ProgressDTO progress = learningPathService.getStudentProgress(studentId);
            return ResponseEntity.ok(progress);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }
    
    /**
     * GET /api/learning-paths/student/{studentId}/recommendations
     * Récupérer les recommandations de contenu pour un étudiant
     */
    @GetMapping("/student/{studentId}/recommendations")
    public ResponseEntity<List<PathStepDTO>> getRecommendations(@PathVariable Long studentId) {
        try {
            List<PathStepDTO> recommendations = learningPathService.getRecommendations(studentId);
            return ResponseEntity.ok(recommendations);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }
    
    /**
     * GET /api/learning-paths/stats
     * Récupérer les statistiques globales des parcours d'apprentissage
     */
    @GetMapping("/stats")
    public ResponseEntity<Map<String, Object>> getLearningPathsStats() {
        try {
            Map<String, Object> stats = learningPathService.getAllLearningPathsStats();
            return ResponseEntity.ok(stats);
        } catch (Exception e) {
            // En cas d'erreur, retourner des stats par défaut
            Map<String, Object> defaultStats = new HashMap<>();
            defaultStats.put("totalPaths", 0);
            defaultStats.put("totalStudentsAssigned", 0);
            defaultStats.put("averagePathScore", 0.0);
            defaultStats.put("pathsDistribution", new HashMap<String, Integer>() {{
                put("path1", 0);
                put("path2", 0);
                put("path3", 0);
            }});
            defaultStats.put("clusteringQuality", 0.0);
            defaultStats.put("lastUpdated", java.time.LocalDateTime.now().toString());
            return ResponseEntity.ok(defaultStats);
        }
    }
    
    /**
     * GET /api/learning-paths/health
     * Endpoint de santé pour vérifier que le service fonctionne
     */
    @GetMapping("/health")
    public ResponseEntity<Map<String, String>> health() {
        Map<String, String> response = new HashMap<>();
        response.put("status", "UP");
        response.put("service", "learning-paths");
        return ResponseEntity.ok(response);
    }
}

