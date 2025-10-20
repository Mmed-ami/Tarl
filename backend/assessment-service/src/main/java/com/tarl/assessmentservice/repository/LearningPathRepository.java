package com.tarl.assessmentservice.repository;

import com.tarl.assessmentservice.entity.LearningPath;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface LearningPathRepository extends JpaRepository<LearningPath, Long> {
    
    // Trouver les parcours par niveau
    List<LearningPath> findByLevel(String level);
    
    // Trouver les parcours par matière
    List<LearningPath> findBySubject(String subject);
    
    // Trouver les parcours par niveau et matière
    List<LearningPath> findByLevelAndSubject(String level, String subject);
    
    // Trouver un parcours spécifique
    Optional<LearningPath> findByLevelAndSubjectAndPathNumber(
        String level, 
        String subject, 
        Integer pathNumber
    );
    
    // Trouver les parcours actifs
    List<LearningPath> findByIsActiveTrue();
    
    // Trouver les parcours actifs par niveau et matière
    @Query("SELECT lp FROM LearningPath lp WHERE lp.level = :level " +
           "AND lp.subject = :subject AND lp.isActive = true " +
           "ORDER BY lp.pathNumber")
    List<LearningPath> findActivePathsByLevelAndSubject(
        @Param("level") String level,
        @Param("subject") String subject
    );
    
    // Compter les parcours par niveau et matière
    Long countByLevelAndSubject(String level, String subject);
}

