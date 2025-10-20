package com.tarl.assessmentservice.repository;

import com.tarl.assessmentservice.entity.StudentPathAssignment;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface StudentPathAssignmentRepository extends JpaRepository<StudentPathAssignment, Long> {
    
    // Trouver les affectations par élève
    List<StudentPathAssignment> findByStudentId(Long studentId);
    
    // Trouver les affectations actuelles d'un élève
    List<StudentPathAssignment> findByStudentIdAndIsCurrentTrue(Long studentId);
    
    // Trouver l'affectation actuelle d'un élève pour une matière
    Optional<StudentPathAssignment> findByStudentIdAndSubjectAndIsCurrentTrue(
        Long studentId, 
        String subject
    );
    
    // Trouver les affectations par parcours
    List<StudentPathAssignment> findByLearningPathId(Long learningPathId);
    
    // Trouver les affectations actuelles par parcours
    @Query("SELECT spa FROM StudentPathAssignment spa WHERE spa.learningPath.id = :pathId " +
           "AND spa.isCurrent = true")
    List<StudentPathAssignment> findCurrentAssignmentsByPath(@Param("pathId") Long pathId);
    
    // Trouver les affectations par matière et niveau
    List<StudentPathAssignment> findBySubjectAndLevel(String subject, String level);
    
    // Trouver les affectations actuelles par matière et niveau
    @Query("SELECT spa FROM StudentPathAssignment spa WHERE spa.subject = :subject " +
           "AND spa.level = :level AND spa.isCurrent = true")
    List<StudentPathAssignment> findCurrentAssignmentsBySubjectAndLevel(
        @Param("subject") String subject,
        @Param("level") String level
    );
    
    // Désactiver toutes les affectations actuelles d'un élève pour une matière
    @Modifying
    @Query("UPDATE StudentPathAssignment spa SET spa.isCurrent = false " +
           "WHERE spa.studentId = :studentId AND spa.subject = :subject AND spa.isCurrent = true")
    void deactivateCurrentAssignmentsForStudentAndSubject(
        @Param("studentId") Long studentId,
        @Param("subject") String subject
    );
    
    // Compter les élèves par parcours
    @Query("SELECT COUNT(DISTINCT spa.studentId) FROM StudentPathAssignment spa " +
           "WHERE spa.learningPath.id = :pathId AND spa.isCurrent = true")
    Long countActiveStudentsByPath(@Param("pathId") Long pathId);
    
    // Obtenir la distribution des élèves par parcours pour un niveau et matière
    @Query("SELECT spa.pathNumber, COUNT(DISTINCT spa.studentId) FROM StudentPathAssignment spa " +
           "WHERE spa.subject = :subject AND spa.level = :level AND spa.isCurrent = true " +
           "GROUP BY spa.pathNumber")
    List<Object[]> getStudentDistributionByPath(
        @Param("subject") String subject,
        @Param("level") String level
    );
}

