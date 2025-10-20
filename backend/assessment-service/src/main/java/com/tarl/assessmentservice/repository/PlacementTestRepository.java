package com.tarl.assessmentservice.repository;

import com.tarl.assessmentservice.entity.PlacementTest;
import com.tarl.assessmentservice.entity.Objective;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface PlacementTestRepository extends JpaRepository<PlacementTest, Long> {
    
    /**
     * Trouve un test par niveau et matière (case-insensitive)
     */
    @Query("SELECT pt FROM PlacementTest pt WHERE UPPER(pt.level) = UPPER(:level) AND UPPER(pt.subject) = UPPER(:subject)")
    Optional<PlacementTest> findByLevelAndSubject(@Param("level") String level, @Param("subject") String subject);
    
    /**
     * Trouve tous les tests d'un niveau
     */
    List<PlacementTest> findByLevel(String level);
    
    /**
     * Trouve tous les tests d'une matière
     */
    List<PlacementTest> findBySubject(String subject);
    
    /**
     * Trouve tous les tests actifs
     */
    List<PlacementTest> findByIsActiveTrue();
    
    /**
     * Trouve tous les tests actifs d'un niveau
     */
    List<PlacementTest> findByLevelAndIsActiveTrue(String level);
    
    /**
     * Vérifie si un test existe pour un niveau et une matière
     */
    boolean existsByLevelAndSubject(String level, String subject);
    
    /**
     * Compte le nombre de tests par niveau
     */
    @Query("SELECT COUNT(pt) FROM PlacementTest pt WHERE pt.level = :level")
    long countByLevel(@Param("level") String level);
    
    /**
     * Trouve un test avec ses objectifs (évite N+1)
     */
    @Query("SELECT DISTINCT pt FROM PlacementTest pt LEFT JOIN FETCH pt.objectives WHERE pt.id = :id")
    Optional<PlacementTest> findByIdWithObjectives(@Param("id") Long id);
    
    /**
     * Trouve un test avec ses objectifs (évite N+1)
     * Recherche insensible à la casse et aux accents
     * Note: Les questions sont chargées séparément pour éviter MultipleBagFetchException
     */
    @Query("SELECT DISTINCT pt FROM PlacementTest pt " +
           "LEFT JOIN FETCH pt.objectives " +
           "WHERE UPPER(pt.level) = UPPER(:level) AND " +
           "(UPPER(pt.subject) = UPPER(:subject) OR " +
           "REPLACE(REPLACE(REPLACE(UPPER(pt.subject), 'É', 'E'), 'È', 'E'), 'Ç', 'C') = REPLACE(REPLACE(REPLACE(UPPER(:subject), 'É', 'E'), 'È', 'E'), 'Ç', 'C'))")
    Optional<PlacementTest> findByLevelAndSubjectWithObjectivesAndQuestions(
        @Param("level") String level, 
        @Param("subject") String subject
    );
    
    /**
     * Charge les questions pour les objectifs d'un test (2ème requête pour éviter MultipleBagFetchException)
     */
    @Query("SELECT DISTINCT obj FROM Objective obj " +
           "LEFT JOIN FETCH obj.questions " +
           "WHERE obj.placementTest.id = :testId")
    List<Objective> findObjectivesWithQuestionsByTestId(@Param("testId") Long testId);
}

