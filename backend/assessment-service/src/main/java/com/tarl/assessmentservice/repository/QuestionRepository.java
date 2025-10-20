package com.tarl.assessmentservice.repository;

import com.tarl.assessmentservice.entity.Question;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface QuestionRepository extends JpaRepository<Question, Long> {
    
    /**
     * Trouve toutes les questions d'un objectif
     */
    List<Question> findByObjectiveIdOrderByDifficultyOrderAsc(Long objectiveId);
    
    /**
     * Trouve toutes les questions actives d'un objectif
     */
    List<Question> findByObjectiveIdAndIsActiveTrueOrderByDifficultyOrderAsc(Long objectiveId);
    
    /**
     * Trouve les questions par niveau de difficulté
     */
    List<Question> findByDifficultyLevel(String difficultyLevel);
    
    /**
     * Trouve les questions par type
     */
    List<Question> findByQuestionType(String questionType);
    
    /**
     * Compte le nombre de questions d'un objectif
     */
    long countByObjectiveId(Long objectiveId);
    
    /**
     * Compte le nombre de questions actives d'un objectif
     */
    long countByObjectiveIdAndIsActiveTrue(Long objectiveId);
    
    /**
     * Trouve toutes les questions d'un test via les objectifs
     */
    @Query("SELECT q FROM Question q " +
           "JOIN q.objective obj " +
           "WHERE obj.placementTest.id = :testId " +
           "ORDER BY obj.objectiveNumber ASC, q.difficultyOrder ASC")
    List<Question> findAllByPlacementTestId(@Param("testId") Long testId);
    
    /**
     * Trouve toutes les questions actives d'un test
     */
    @Query("SELECT q FROM Question q " +
           "JOIN q.objective obj " +
           "WHERE obj.placementTest.id = :testId " +
           "AND q.isActive = true " +
           "ORDER BY obj.objectiveNumber ASC, q.difficultyOrder ASC")
    List<Question> findActiveByPlacementTestId(@Param("testId") Long testId);
    
    /**
     * Trouve les questions par niveau et matière
     */
    @Query("SELECT q FROM Question q " +
           "JOIN q.objective obj " +
           "JOIN obj.placementTest pt " +
           "WHERE pt.level = :level AND pt.subject = :subject " +
           "AND q.isActive = true " +
           "ORDER BY obj.objectiveNumber ASC, q.difficultyOrder ASC")
    List<Question> findByLevelAndSubject(
        @Param("level") String level,
        @Param("subject") String subject
    );
    
    /**
     * Supprime toutes les questions d'un objectif
     */
    void deleteByObjectiveId(Long objectiveId);
    
    /**
     * Trouve une question par ID avec son objectif chargé (évite LazyInitializationException)
     */
    @Query("SELECT q FROM Question q LEFT JOIN FETCH q.objective WHERE q.id = :id")
    Optional<Question> findByIdWithObjective(@Param("id") Long id);
}

