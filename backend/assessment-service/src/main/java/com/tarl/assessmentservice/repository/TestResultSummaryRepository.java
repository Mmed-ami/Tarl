package com.tarl.assessmentservice.repository;

import com.tarl.assessmentservice.entity.TestResultSummary;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface TestResultSummaryRepository extends JpaRepository<TestResultSummary, Long> {
    
    List<TestResultSummary> findByStudentId(Long studentId);
    
    List<TestResultSummary> findByTestId(Long testId);
    
    Optional<TestResultSummary> findByTestIdAndStudentId(Long testId, Long studentId);
    
    List<TestResultSummary> findBySubjectAndLevel(String subject, String level);
}

