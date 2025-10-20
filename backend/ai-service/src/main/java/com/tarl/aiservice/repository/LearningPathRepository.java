package com.tarl.aiservice.repository;

import com.tarl.aiservice.entity.LearningPath;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

/**
 * Repository pour gérer les parcours d'apprentissage
 */
@Repository
public interface LearningPathRepository extends JpaRepository<LearningPath, Long> {
    
    /**
     * Récupérer tous les parcours d'un utilisateur
     */
    List<LearningPath> findByUserIdOrderByCreatedAtDesc(Long userId);
    
    /**
     * Récupérer tous les parcours d'un étudiant par studentId
     */
    List<LearningPath> findByStudentIdOrderByCreatedAtDesc(Long studentId);
    
    /**
     * Récupérer les parcours actifs d'un utilisateur
     */
    List<LearningPath> findByUserIdAndStatusOrderByCreatedAtDesc(Long userId, String status);
    
    /**
     * Récupérer les parcours d'un étudiant par statut
     */
    List<LearningPath> findByStudentIdAndStatusOrderByCreatedAtDesc(Long studentId, String status);
    
    /**
     * Récupérer les parcours par matière
     */
    List<LearningPath> findBySubjectOrderByCreatedAtDesc(String subject);
    
    /**
     * Récupérer les parcours par matière et niveau
     */
    List<LearningPath> findBySubjectAndCurrentLevelOrderByCreatedAtDesc(String subject, String currentLevel);
    
    /**
     * Récupérer les parcours par niveau
     */
    List<LearningPath> findByCurrentLevelOrderByCreatedAtDesc(String currentLevel);
    
    /**
     * Récupérer tous les parcours triés par date de création
     */
    List<LearningPath> findAllByOrderByCreatedAtDesc();
    
    /**
     * Récupérer les parcours d'un utilisateur pour une matière spécifique
     */
    List<LearningPath> findByUserIdAndSubjectOrderByCreatedAtDesc(Long userId, String subject);
    
    /**
     * Récupérer le parcours actif d'un étudiant pour une matière
     */
    Optional<LearningPath> findFirstByStudentIdAndSubjectAndStatusOrderByCreatedAtDesc(
        Long studentId, String subject, String status);
    
    /**
     * Compter le nombre de parcours d'un utilisateur
     */
    long countByUserId(Long userId);
    
    /**
     * Compter le nombre de parcours complétés d'un utilisateur
     */
    long countByUserIdAndStatus(Long userId, String status);
    
    /**
     * Vérifier si un utilisateur a un parcours actif pour une matière
     */
    boolean existsByUserIdAndSubjectAndStatus(Long userId, String subject, String status);
    
    /**
     * Récupérer les parcours avec progression incomplète
     */
    @Query("SELECT lp FROM LearningPath lp WHERE lp.userId = :userId AND lp.progressPercentage < 100")
    List<LearningPath> findIncompletePathsByUserId(@Param("userId") Long userId);
    
    /**
     * Compter le nombre d'étudiants distincts assignés
     */
    @Query("SELECT COUNT(DISTINCT lp.studentId) FROM LearningPath lp WHERE lp.studentId IS NOT NULL")
    long countDistinctByStudentIdIsNotNull();
    
    /**
     * Compter les parcours par statut
     */
    long countByStatus(String status);
}

