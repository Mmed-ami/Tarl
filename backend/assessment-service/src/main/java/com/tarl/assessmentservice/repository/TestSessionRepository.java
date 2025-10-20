package com.tarl.assessmentservice.repository;

import com.tarl.assessmentservice.entity.TestSession;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface TestSessionRepository extends JpaRepository<TestSession, Long> {
    
    // Trouver les sessions par élève
    List<TestSession> findByStudentId(Long studentId);
    
    // Trouver les sessions par élève et matière
    List<TestSession> findByStudentIdAndSubject(Long studentId, String subject);
    
    // Trouver les sessions par élève et niveau
    List<TestSession> findByStudentIdAndLevel(Long studentId, String level);
    
    // Trouver les sessions par statut
    List<TestSession> findBySessionStatus(String status);
    
    // Trouver les sessions en cours d'un élève
    List<TestSession> findByStudentIdAndSessionStatus(Long studentId, String status);
    
    // Trouver la dernière session en cours d'un élève pour une matière
    @Query("SELECT ts FROM TestSession ts WHERE ts.studentId = :studentId " +
           "AND ts.subject = :subject AND ts.sessionStatus = 'in_progress' " +
           "ORDER BY ts.startedAt DESC")
    Optional<TestSession> findCurrentSessionByStudentAndSubject(
        @Param("studentId") Long studentId,
        @Param("subject") String subject
    );
    
    // Trouver toutes les sessions complétées d'un élève
    @Query("SELECT ts FROM TestSession ts WHERE ts.studentId = :studentId " +
           "AND ts.sessionStatus = 'completed' ORDER BY ts.completedAt DESC")
    List<TestSession> findCompletedSessionsByStudent(@Param("studentId") Long studentId);
    
    // Compter les sessions par test
    Long countByTestId(Long testId);
    
    // Compter les sessions complétées par élève
    @Query("SELECT COUNT(ts) FROM TestSession ts WHERE ts.studentId = :studentId " +
           "AND ts.sessionStatus = 'completed'")
    Long countCompletedSessionsByStudent(@Param("studentId") Long studentId);
}

