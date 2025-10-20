package com.tarl.aiservice.repository;

import com.tarl.aiservice.entity.PathStep;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

/**
 * Repository pour gérer les étapes de parcours
 */
@Repository
public interface PathStepRepository extends JpaRepository<PathStep, Long> {
    
    /**
     * Récupérer toutes les étapes d'un parcours ordonnées
     */
    List<PathStep> findByLearningPathIdOrderByStepOrderAsc(Long learningPathId);
    
    /**
     * Récupérer les étapes complétées d'un parcours
     */
    List<PathStep> findByLearningPathIdAndStatusOrderByStepOrderAsc(Long learningPathId, String status);
    
    /**
     * Récupérer la prochaine étape non commencée d'un parcours
     */
    Optional<PathStep> findFirstByLearningPathIdAndStatusOrderByStepOrderAsc(
        Long learningPathId, String status);
    
    /**
     * Compter le nombre d'étapes d'un parcours
     */
    long countByLearningPathId(Long learningPathId);
    
    /**
     * Compter le nombre d'étapes complétées d'un parcours
     */
    long countByLearningPathIdAndStatus(Long learningPathId, String status);
    
    /**
     * Récupérer une étape spécifique d'un parcours
     */
    Optional<PathStep> findByLearningPathIdAndStepOrder(Long learningPathId, Integer stepOrder);
    
    /**
     * Vérifier si un parcours a encore des étapes non complétées
     */
    @Query("SELECT CASE WHEN COUNT(ps) > 0 THEN true ELSE false END FROM PathStep ps " +
           "WHERE ps.learningPath.id = :learningPathId AND ps.status != 'COMPLETED'")
    boolean hasIncompleteSteps(@Param("learningPathId") Long learningPathId);
    
    /**
     * Récupérer le score moyen des étapes complétées d'un parcours
     */
    @Query("SELECT AVG(ps.score) FROM PathStep ps WHERE ps.learningPath.id = :learningPathId " +
           "AND ps.status = 'COMPLETED' AND ps.score IS NOT NULL")
    Double getAverageScoreByLearningPathId(@Param("learningPathId") Long learningPathId);
    
    /**
     * Récupérer le score moyen de tous les parcours
     */
    @Query("SELECT AVG(ps.score) FROM PathStep ps WHERE ps.status = 'COMPLETED' AND ps.score IS NOT NULL")
    Double getAverageScoreForAllPaths();
    
    /**
     * Supprimer toutes les étapes d'un parcours
     */
    void deleteByLearningPathId(Long learningPathId);
}

