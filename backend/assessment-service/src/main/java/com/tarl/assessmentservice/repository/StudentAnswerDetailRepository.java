package com.tarl.assessmentservice.repository;

import com.tarl.assessmentservice.entity.StudentAnswerDetail;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * Repository pour les détails des réponses des étudiants
 */
@Repository
public interface StudentAnswerDetailRepository extends JpaRepository<StudentAnswerDetail, Long> {
    
    /**
     * Trouve toutes les réponses détaillées d'un étudiant pour un test
     */
    List<StudentAnswerDetail> findByStudentIdAndTestId(Long studentId, Long testId);
    
    /**
     * Trouve toutes les réponses d'un étudiant
     */
    List<StudentAnswerDetail> findByStudentId(Long studentId);
    
    /**
     * Trouve toutes les réponses pour un test
     */
    List<StudentAnswerDetail> findByTestId(Long testId);
    
    /**
     * Trouve les réponses pour une question spécifique
     */
    List<StudentAnswerDetail> findByQuestionId(Long questionId);
}

