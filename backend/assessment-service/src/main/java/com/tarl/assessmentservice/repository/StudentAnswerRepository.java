package com.tarl.assessmentservice.repository;

import com.tarl.assessmentservice.entity.StudentAnswer;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface StudentAnswerRepository extends JpaRepository<StudentAnswer, Long> {
    
    // Trouver les réponses par session
    List<StudentAnswer> findBySessionId(Long sessionId);
    
    // Trouver les réponses par élève
    List<StudentAnswer> findByStudentId(Long studentId);
    
    // Trouver les réponses d'une session pour un élève
    List<StudentAnswer> findBySessionIdAndStudentId(Long sessionId, Long studentId);
    
    // Trouver les réponses correctes d'une session
    @Query("SELECT sa FROM StudentAnswer sa WHERE sa.session.id = :sessionId AND sa.isCorrect = true")
    List<StudentAnswer> findCorrectAnswersBySession(@Param("sessionId") Long sessionId);
    
    // Trouver les réponses incorrectes d'une session
    @Query("SELECT sa FROM StudentAnswer sa WHERE sa.session.id = :sessionId AND sa.isCorrect = false")
    List<StudentAnswer> findIncorrectAnswersBySession(@Param("sessionId") Long sessionId);
    
    // Compter les bonnes réponses par session
    @Query("SELECT COUNT(sa) FROM StudentAnswer sa WHERE sa.session.id = :sessionId AND sa.isCorrect = true")
    Long countCorrectAnswersBySession(@Param("sessionId") Long sessionId);
    
    // Compter le nombre total de réponses par session
    Long countBySessionId(Long sessionId);
    
    // Obtenir les réponses par objectif pour une session
    @Query("SELECT sa FROM StudentAnswer sa " +
           "JOIN sa.question q " +
           "JOIN q.objective o " +
           "WHERE sa.session.id = :sessionId AND o.objectiveNumber = :objectiveNumber")
    List<StudentAnswer> findBySessionAndObjectiveNumber(
        @Param("sessionId") Long sessionId,
        @Param("objectiveNumber") Integer objectiveNumber
    );
    
    // Obtenir les réponses par difficulté pour une session
    @Query("SELECT sa FROM StudentAnswer sa " +
           "JOIN sa.question q " +
           "WHERE sa.session.id = :sessionId AND q.difficultyLevel = :difficulty")
    List<StudentAnswer> findBySessionAndDifficulty(
        @Param("sessionId") Long sessionId,
        @Param("difficulty") String difficulty
    );
}

