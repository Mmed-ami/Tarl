package com.tarl.aiservice.service;

import com.tarl.aiservice.dto.*;
import com.tarl.aiservice.entity.LearningPath;
import com.tarl.aiservice.entity.PathStep;
import com.tarl.aiservice.repository.LearningPathRepository;
import com.tarl.aiservice.repository.PathStepRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.stream.Collectors;

/**
 * Service pour gérer les parcours d'apprentissage
 */
@Service
@Transactional
public class LearningPathService {
    
    @Autowired
    private LearningPathRepository learningPathRepository;
    
    @Autowired
    private PathStepRepository pathStepRepository;
    
    /**
     * Créer un nouveau parcours d'apprentissage
     */
    public LearningPathDTO createLearningPath(CreateLearningPathRequest request) {
        LearningPath learningPath = new LearningPath(
            request.getUserId(),
            request.getStudentId(),
            request.getSubject(),
            request.getCurrentLevel(),
            request.getTargetLevel()
        );
        
        learningPath = learningPathRepository.save(learningPath);
        
        // Créer des étapes par défaut basées sur le niveau
        createDefaultSteps(learningPath);
        
        return convertToDTO(learningPath);
    }
    
    /**
     * Récupérer un parcours par ID
     */
    public LearningPathDTO getLearningPath(Long id) {
        LearningPath learningPath = learningPathRepository.findById(id)
            .orElseThrow(() -> new RuntimeException("Parcours d'apprentissage non trouvé avec l'ID: " + id));
        return convertToDTO(learningPath);
    }
    
    /**
     * Récupérer tous les parcours d'un utilisateur
     */
    public List<LearningPathDTO> getLearningPathsByUserId(Long userId) {
        List<LearningPath> paths = learningPathRepository.findByUserIdOrderByCreatedAtDesc(userId);
        return paths.stream()
            .map(this::convertToDTO)
            .collect(Collectors.toList());
    }
    
    /**
     * Récupérer tous les parcours d'un étudiant par studentId
     */
    public List<LearningPathDTO> getLearningPathsByStudentId(Long studentId) {
        List<LearningPath> paths = learningPathRepository.findByStudentIdOrderByCreatedAtDesc(studentId);
        return paths.stream()
            .map(this::convertToDTO)
            .collect(Collectors.toList());
    }
    
    /**
     * Récupérer le parcours actif d'un étudiant pour une matière
     */
    public LearningPathDTO getActiveLearningPathByStudentAndSubject(Long studentId, String subject) {
        return learningPathRepository
            .findFirstByStudentIdAndSubjectAndStatusOrderByCreatedAtDesc(studentId, subject, "ACTIVE")
            .map(this::convertToDTO)
            .orElse(null);
    }
    
    /**
     * Récupérer les parcours d'apprentissage filtrés par classe, matière et niveau
     */
    public List<LearningPathDTO> getLearningPathsByFilters(Long classId, String subject, String level) {
        List<LearningPath> paths;
        
        if (classId != null && subject != null && level != null) {
            // Filtrer par tous les paramètres
            paths = learningPathRepository.findBySubjectAndCurrentLevelOrderByCreatedAtDesc(subject, level);
        } else if (subject != null && level != null) {
            // Filtrer par matière et niveau uniquement
            paths = learningPathRepository.findBySubjectAndCurrentLevelOrderByCreatedAtDesc(subject, level);
        } else if (subject != null) {
            // Filtrer par matière uniquement
            paths = learningPathRepository.findBySubjectOrderByCreatedAtDesc(subject);
        } else if (level != null) {
            // Filtrer par niveau uniquement
            paths = learningPathRepository.findByCurrentLevelOrderByCreatedAtDesc(level);
        } else {
            // Aucun filtre : retourner tous les parcours
            paths = learningPathRepository.findAllByOrderByCreatedAtDesc();
        }
        
        return paths.stream()
            .map(this::convertToDTO)
            .collect(Collectors.toList());
    }
    
    /**
     * Mettre à jour un parcours d'apprentissage
     */
    public LearningPathDTO updateLearningPath(Long id, UpdateLearningPathRequest request) {
        LearningPath learningPath = learningPathRepository.findById(id)
            .orElseThrow(() -> new RuntimeException("Parcours d'apprentissage non trouvé avec l'ID: " + id));
        
        if (request.getCurrentLevel() != null) {
            learningPath.setCurrentLevel(request.getCurrentLevel());
        }
        if (request.getTargetLevel() != null) {
            learningPath.setTargetLevel(request.getTargetLevel());
        }
        if (request.getStatus() != null) {
            learningPath.setStatus(request.getStatus());
            if ("COMPLETED".equals(request.getStatus())) {
                learningPath.setCompletedAt(LocalDateTime.now());
                learningPath.setProgressPercentage(100.0);
            }
        }
        
        learningPath = learningPathRepository.save(learningPath);
        return convertToDTO(learningPath);
    }
    
    /**
     * Supprimer un parcours d'apprentissage
     */
    public void deleteLearningPath(Long id) {
        if (!learningPathRepository.existsById(id)) {
            throw new RuntimeException("Parcours d'apprentissage non trouvé avec l'ID: " + id);
        }
        learningPathRepository.deleteById(id);
    }
    
    /**
     * Récupérer les étapes d'un parcours
     */
    public List<PathStepDTO> getPathSteps(Long learningPathId) {
        List<PathStep> steps = pathStepRepository.findByLearningPathIdOrderByStepOrderAsc(learningPathId);
        return steps.stream()
            .map(this::convertStepToDTO)
            .collect(Collectors.toList());
    }
    
    /**
     * Marquer une étape comme complétée
     */
    public PathStepDTO completeStep(Long learningPathId, Long stepId, Double score) {
        PathStep step = pathStepRepository.findById(stepId)
            .orElseThrow(() -> new RuntimeException("Étape non trouvée avec l'ID: " + stepId));
        
        if (!step.getLearningPath().getId().equals(learningPathId)) {
            throw new RuntimeException("Cette étape n'appartient pas au parcours spécifié");
        }
        
        step.complete(score);
        step = pathStepRepository.save(step);
        
        // Mettre à jour la progression du parcours
        LearningPath learningPath = step.getLearningPath();
        learningPath.calculateProgress();
        learningPathRepository.save(learningPath);
        
        return convertStepToDTO(step);
    }
    
    /**
     * Récupérer la progression d'un étudiant
     */
    public ProgressDTO getStudentProgress(Long studentId) {
        List<LearningPath> paths = learningPathRepository.findByStudentIdOrderByCreatedAtDesc(studentId);
        
        if (paths.isEmpty()) {
            ProgressDTO progress = new ProgressDTO();
            progress.setProgressPercentage(0.0);
            progress.setTotalSteps(0);
            progress.setCompletedSteps(0);
            progress.setStatus("NOT_STARTED");
            return progress;
        }
        
        // Prendre le parcours le plus récent
        LearningPath latestPath = paths.get(0);
        return buildProgressDTO(latestPath);
    }
    
    /**
     * Récupérer les recommandations de contenu pour un étudiant
     */
    public List<PathStepDTO> getRecommendations(Long studentId) {
        List<LearningPath> activePaths = learningPathRepository
            .findByStudentIdAndStatusOrderByCreatedAtDesc(studentId, "ACTIVE");
        
        if (activePaths.isEmpty()) {
            return List.of();
        }
        
        // Recommander les prochaines étapes non commencées
        return activePaths.stream()
            .flatMap(path -> pathStepRepository
                .findByLearningPathIdAndStatusOrderByStepOrderAsc(path.getId(), "NOT_STARTED")
                .stream())
            .limit(5) // Limiter à 5 recommandations
            .map(this::convertStepToDTO)
            .collect(Collectors.toList());
    }
    
    /**
     * Récupérer les statistiques globales des parcours d'apprentissage
     */
    public java.util.Map<String, Object> getAllLearningPathsStats() {
        java.util.Map<String, Object> stats = new java.util.HashMap<>();
        
        // Nombre total de parcours
        long totalPaths = learningPathRepository.count();
        stats.put("totalPaths", totalPaths);
        
        // Nombre total d'étudiants assignés (distinct)
        long totalStudents = learningPathRepository.countDistinctByStudentIdIsNotNull();
        stats.put("totalStudentsAssigned", totalStudents);
        
        // Score moyen des parcours
        Double averageScore = pathStepRepository.getAverageScoreForAllPaths();
        stats.put("averagePathScore", averageScore != null ? averageScore : 0.0);
        
        // Distribution des parcours par statut
        java.util.Map<String, Long> statusDistribution = new java.util.HashMap<>();
        statusDistribution.put("active", learningPathRepository.countByStatus("ACTIVE"));
        statusDistribution.put("completed", learningPathRepository.countByStatus("COMPLETED"));
        statusDistribution.put("paused", learningPathRepository.countByStatus("PAUSED"));
        stats.put("statusDistribution", statusDistribution);
        
        // Qualité du clustering (simulation pour l'instant)
        stats.put("clusteringQuality", 0.85);
        
        // Date de dernière mise à jour
        stats.put("lastUpdated", LocalDateTime.now().toString());
        
        return stats;
    }
    
    // ====== Méthodes privées ======
    
    /**
     * Créer des étapes par défaut pour un nouveau parcours
     */
    private void createDefaultSteps(LearningPath learningPath) {
        // Créer 5 étapes par défaut
        PathStep step1 = new PathStep("Évaluation initiale", 
            "Évaluation de votre niveau actuel", 1, "ASSESSMENT");
        step1.setEstimatedDuration(30);
        
        PathStep step2 = new PathStep("Leçons de base", 
            "Apprentissage des concepts fondamentaux", 2, "LESSON");
        step2.setEstimatedDuration(60);
        
        PathStep step3 = new PathStep("Exercices pratiques", 
            "Mise en pratique des concepts appris", 3, "EXERCISE");
        step3.setEstimatedDuration(45);
        
        PathStep step4 = new PathStep("Révision et consolidation", 
            "Révision des points clés", 4, "LESSON");
        step4.setEstimatedDuration(30);
        
        PathStep step5 = new PathStep("Évaluation finale", 
            "Test de validation des acquis", 5, "ASSESSMENT");
        step5.setEstimatedDuration(45);
        
        learningPath.addStep(step1);
        learningPath.addStep(step2);
        learningPath.addStep(step3);
        learningPath.addStep(step4);
        learningPath.addStep(step5);
        
        pathStepRepository.saveAll(List.of(step1, step2, step3, step4, step5));
    }
    
    /**
     * Convertir une entité LearningPath en DTO
     */
    private LearningPathDTO convertToDTO(LearningPath learningPath) {
        LearningPathDTO dto = new LearningPathDTO();
        dto.setId(learningPath.getId());
        dto.setUserId(learningPath.getUserId());
        dto.setStudentId(learningPath.getStudentId());
        dto.setSubject(learningPath.getSubject());
        dto.setCurrentLevel(learningPath.getCurrentLevel());
        dto.setTargetLevel(learningPath.getTargetLevel());
        dto.setProgressPercentage(learningPath.getProgressPercentage());
        dto.setStatus(learningPath.getStatus());
        dto.setCreatedAt(learningPath.getCreatedAt());
        dto.setUpdatedAt(learningPath.getUpdatedAt());
        dto.setCompletedAt(learningPath.getCompletedAt());
        
        // Ajouter les statistiques
        List<PathStep> steps = pathStepRepository.findByLearningPathIdOrderByStepOrderAsc(learningPath.getId());
        dto.setTotalSteps(steps.size());
        dto.setCompletedSteps((int) steps.stream().filter(s -> "COMPLETED".equals(s.getStatus())).count());
        
        Double avgScore = pathStepRepository.getAverageScoreByLearningPathId(learningPath.getId());
        dto.setAverageScore(avgScore != null ? avgScore : 0.0);
        
        // Ajouter les étapes
        dto.setSteps(steps.stream().map(this::convertStepToDTO).collect(Collectors.toList()));
        
        return dto;
    }
    
    /**
     * Convertir une entité PathStep en DTO
     */
    private PathStepDTO convertStepToDTO(PathStep step) {
        PathStepDTO dto = new PathStepDTO();
        dto.setId(step.getId());
        dto.setLearningPathId(step.getLearningPath().getId());
        dto.setStepOrder(step.getStepOrder());
        dto.setTitle(step.getTitle());
        dto.setDescription(step.getDescription());
        dto.setContentType(step.getContentType());
        dto.setContentId(step.getContentId());
        dto.setEstimatedDuration(step.getEstimatedDuration());
        dto.setStatus(step.getStatus());
        dto.setCompletedAt(step.getCompletedAt());
        dto.setScore(step.getScore());
        dto.setCreatedAt(step.getCreatedAt());
        dto.setUpdatedAt(step.getUpdatedAt());
        return dto;
    }
    
    /**
     * Construire un DTO de progression
     */
    private ProgressDTO buildProgressDTO(LearningPath learningPath) {
        ProgressDTO progress = new ProgressDTO();
        progress.setLearningPathId(learningPath.getId());
        progress.setSubject(learningPath.getSubject());
        progress.setProgressPercentage(learningPath.getProgressPercentage());
        progress.setStatus(learningPath.getStatus());
        
        List<PathStep> steps = pathStepRepository.findByLearningPathIdOrderByStepOrderAsc(learningPath.getId());
        progress.setTotalSteps(steps.size());
        progress.setCompletedSteps((int) steps.stream().filter(s -> "COMPLETED".equals(s.getStatus())).count());
        progress.setInProgressSteps((int) steps.stream().filter(s -> "IN_PROGRESS".equals(s.getStatus())).count());
        progress.setNotStartedSteps((int) steps.stream().filter(s -> "NOT_STARTED".equals(s.getStatus())).count());
        
        Double avgScore = pathStepRepository.getAverageScoreByLearningPathId(learningPath.getId());
        progress.setAverageScore(avgScore != null ? avgScore : 0.0);
        
        // Trouver l'étape actuelle
        steps.stream()
            .filter(s -> "IN_PROGRESS".equals(s.getStatus()))
            .findFirst()
            .ifPresent(s -> progress.setCurrentStepTitle(s.getTitle()));
        
        return progress;
    }
}

