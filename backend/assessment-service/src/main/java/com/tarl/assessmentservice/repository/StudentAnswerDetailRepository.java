package com.tarl.assessmentservice.repository;

import com.tarl.assessmentservice.entity.StudentAnswerDetail;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface StudentAnswerDetailRepository extends JpaRepository<StudentAnswerDetail, Long> {
    
    List<StudentAnswerDetail> findByTestIdAndStudentId(Long testId, Long studentId);
    
    List<StudentAnswerDetail> findByStudentId(Long studentId);
    
    List<StudentAnswerDetail> findByTestId(Long testId);
    
    List<StudentAnswerDetail> findByStudentIdAndTestId(Long studentId, Long testId);
}

