package com.tarl.assessmentservice.repository;

import com.tarl.assessmentservice.entity.Objective;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface ObjectiveRepository extends JpaRepository<Objective, Long> {
    
    /**
     * Trouve tous les objectifs d'un test
     */
    List<Objective> findByPlacementTestIdOrderByObjectiveNumberAsc(Long placementTestId);
    
    /**
     * Trouve un objectif par son code
     */
    Optional<Objective> findByCode(String code);
    
    /**
     * Vérifie si un code d'objectif existe
     */
    boolean existsByCode(String code);
    
    /**
     * Trouve les objectifs d'un test avec leurs questions (évite N+1)
     */
    @Query("SELECT DISTINCT obj FROM Objective obj " +
           "LEFT JOIN FETCH obj.questions " +
           "WHERE obj.placementTest.id = :testId " +
           "ORDER BY obj.objectiveNumber ASC")
    List<Objective> findByPlacementTestIdWithQuestions(@Param("testId") Long testId);
    
    /**
     * Trouve les objectifs par niveau et matière avec leurs questions
     */
    @Query("SELECT DISTINCT obj FROM Objective obj " +
           "LEFT JOIN FETCH obj.questions " +
           "WHERE obj.placementTest.level = :level " +
           "AND obj.placementTest.subject = :subject " +
           "ORDER BY obj.objectiveNumber ASC")
    List<Objective> findByLevelAndSubjectWithQuestions(
        @Param("level") String level,
        @Param("subject") String subject
    );
    
    /**
     * Compte le nombre d'objectifs d'un test
     */
    long countByPlacementTestId(Long placementTestId);
    
    /**
     * Supprime tous les objectifs d'un test
     */
    void deleteByPlacementTestId(Long placementTestId);
}

